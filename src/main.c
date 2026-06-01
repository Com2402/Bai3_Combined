#include <stdio.h>
#include "calc.h"
#include "logger.h"

int main() {
    double a = 10.5, b = 2.5;
    double result;
    printf("Log\n\n");
    log_info("Bat dau");
    //cộng
    result = add(a, b);
    printf("%.2f + %.2f = %.2f\n", a, b, result);
    log_info("Phep cong ok");
    //trừ
    result = subtract(a, b);
    printf("%.2f - %.2f = %.2f\n", a, b, result);
    log_info("Phep tru ok");
    //nhân
    result = multiply(a, b);
    printf("%.2f * %.2f = %.2f\n", a, b, result);
    log_info("Phep nhan ok");
    // chia
    result = divide(a, b);
    if (result == -1) {
        printf("%.2f / %.2f = Loi chia cho 0\n", a, b);
        log_error("Loi chia cho 0 roi");
    } else {
        printf("%.2f / %.2f = %.2f\n", a, b, result);
        log_info("Phep chia ok");
    }
    //chia cho 0
    printf("\nKiem tra phep chia cho 0\n");
    result = divide(5.0, 0.0);
    if (result == -1) {
        printf("5.0 / 0.0 = loi chia cho 0\n");
        log_error("Chia cho 0: 5.0 / 0.0");
    }
    printf("\n Ketqua da duoc lluu vao app.log\n");
    log_info("Ket thuc");

    return 0;
}