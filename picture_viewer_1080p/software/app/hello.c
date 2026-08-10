#include <stdio.h>
#include "FreeRTOS.h"
#include "task.h"
#include "timers.h"
#include "semphr.h"
#include "system.h"
#include "sys/alt_irq.h"

#define TASK_STACKSIZE  2048
/* Task priority setting : Task1 > Task2 > Task3 */
#define TASK1_PRIORITY  (tskIDLE_PRIORITY + 3)
#define TASK2_PRIORITY  (tskIDLE_PRIORITY + 2)
#define TASK3_PRIORITY  (tskIDLE_PRIORITY + 1)
#define TASK4_PRIORITY  (tskIDLE_PRIORITY + 1)

/* PIO register offsets (word-addressed peripherals, byte offsets shown) */
#define PIO_IRQMASK_OFFSET   0x8
#define PIO_EDGECAP_OFFSET   0xC

SemaphoreHandle_t g_mutex;
SemaphoreHandle_t g_key_sem;

volatile uint32_t *sdram_p = (volatile uint32_t *) SDRAM_BASE;
volatile uint32_t *led_p = (volatile uint32_t *) PIO_LED_BASE;
volatile uint32_t *key_p = (volatile uint32_t *) PIO_KEY_BASE;
volatile uint32_t *sw_p  = (volatile uint32_t *) PIO_SW_BASE;

#define NUM_PRINTS_PER_TASK 5
int t1_ms_slept = 750 / portTICK_PERIOD_MS;
int t2_ms_slept = 450 / portTICK_PERIOD_MS;
int t3_ms_slept = 250 / portTICK_PERIOD_MS;

void prvTask1(void* pvParameters)
{
    int i = 0;
    int ms_slept = (*((int *)pvParameters));
    while (1)
    {
        xSemaphoreTake(g_mutex,portMAX_DELAY);
        if (i < NUM_PRINTS_PER_TASK) {
            printf("Hello from task1: %d\n\n", i++);
        }
        else
        {
        	*led_p = 0xA;
        }
        uint32_t key_val = *key_p & 0x3;
        uint32_t sw_val  = *sw_p & 0x3;
        printf("KEY: %x  SW: %x\n", (unsigned int)key_val, (unsigned int)sw_val);
        printf("writing to memory DEADBEEF\n");
        sdram_p[0] = 0xDEADBEEF;
        xSemaphoreGive(g_mutex);
        vTaskDelay(ms_slept);
    }
}
void prvTask2(void* pvParameters)
{
    int i = 0;
    int ms_slept = (*((int *)pvParameters));
    while (1)
    {
        xSemaphoreTake(g_mutex,portMAX_DELAY);
        if (i < NUM_PRINTS_PER_TASK) {
            printf("Hello from task2: %d\n\n", i++);
        }
        printf("memory has been read as %x\n",sdram_p[0]);
        xSemaphoreGive(g_mutex);
        vTaskDelay(ms_slept);
    }
}
void prvTask3(void* pvParameters)
{
    int i = 0;
    int ms_slept = (*((int *)pvParameters));
    while (1)
    {
        xSemaphoreTake(g_mutex,portMAX_DELAY);
        if (i < NUM_PRINTS_PER_TASK) {
            printf("Hello from task3: %d\n\n", i++);
        }
        xSemaphoreGive(g_mutex);
        vTaskDelay(ms_slept);
    }
}

/* ---------------- Button (KEY) interrupt ---------------- */

void pio_key_isr(void* context)
{
    BaseType_t xHigherPriorityTaskWoken = pdFALSE;

    /* clear the edge-capture register so the IRQ doesn't keep re-firing */
    volatile uint32_t *key_edge_p = (volatile uint32_t *)(PIO_KEY_BASE + PIO_EDGECAP_OFFSET);
    *key_edge_p = 0x3;

    xSemaphoreGiveFromISR(g_key_sem, &xHigherPriorityTaskWoken);
    portYIELD_FROM_ISR(xHigherPriorityTaskWoken);
}

void prvTask4(void* pvParameters)
{
    g_key_sem = xSemaphoreCreateBinary();

    alt_ic_isr_register(PIO_KEY_IRQ_INTERRUPT_CONTROLLER_ID,
                         PIO_KEY_IRQ,
                         pio_key_isr,
                         NULL,
                         NULL);

    /* unmask both key bits so the PIO actually generates the interrupt */
    volatile uint32_t *key_irqmask_p = (volatile uint32_t *)(PIO_KEY_BASE + PIO_IRQMASK_OFFSET);
    *key_irqmask_p = 0x3;

    while (1)
    {
        xSemaphoreTake(g_key_sem, portMAX_DELAY);   /* blocks until a press fires the ISR */

        xSemaphoreTake(g_mutex, portMAX_DELAY);
        printf("Button press interrupt fired! KEY: %x\n", (unsigned int)(*key_p & 0x3));
        xSemaphoreGive(g_mutex);
    }
}

int main(void)
{
    printf("Hello FreeRTOS from main...\n");
    fflush(stdout);
    g_mutex = xSemaphoreCreateMutex();
    if (pdFAIL == xTaskCreate( prvTask1, "Task1", TASK_STACKSIZE,
                              &t1_ms_slept, TASK1_PRIORITY, NULL )){
        printf("Task1 creation fail!!!!\n");

           }
    if (pdFAIL == xTaskCreate( prvTask2, "Task2", TASK_STACKSIZE,
                              &t2_ms_slept, TASK2_PRIORITY, NULL )){
        printf("Task2 creation fail!!!!\n");
    }
    if (pdFAIL == xTaskCreate( prvTask3, "Task3", TASK_STACKSIZE,
&t3_ms_slept, TASK3_PRIORITY, NULL )){
        printf("Task3 creation fail!!!!\n");
    }
    if (pdFAIL == xTaskCreate( prvTask4, "Task4", TASK_STACKSIZE,
                              NULL, TASK4_PRIORITY, NULL )){
        printf("Task4 creation fail!!!!\n");
    }
    vTaskStartScheduler();
    for( ;; );
}
