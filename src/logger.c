#include "logger.h"
#include <stdio.h>
#include <time.h>

static char timestamp[64];

char* get_timestamp(void) {
    time_t now = time(NULL);
    struct tm *t = localtime(&now);
    strftime(timestamp, sizeof(timestamp), "%Y-%m-%d %H:%M:%S", t);
    return timestamp;
}

void log_info(const char *message) {
    FILE *fp = fopen("app.log", "a");
    if (fp != NULL) {
        fprintf(fp, "INFO %s - %s\n", get_timestamp(), message);
        fclose(fp);
    }
}

void log_error(const char *message) {
    FILE *fp = fopen("app.log", "a");
    if (fp != NULL) {
        fprintf(fp, "ERROR %s - %s\n", get_timestamp(), message);
        fclose(fp);
    }
}