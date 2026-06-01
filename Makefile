# Biến
CC = gcc
CFLAGS = -Wall -fPIC -Iinclude
LDFLAGS = -Llib -lcalc -Wl,-rpath=$(PWD)/lib

# Thư mục
SRC_DIR = src
OBJ_DIR = obj
LIB_DIR = lib
BIN_DIR = bin

# Tự động tìm tất cả file .c
SRCS = $(wildcard $(SRC_DIR)/*.c)
OBJS = $(patsubst $(SRC_DIR)/%.c, $(OBJ_DIR)/%.o, $(SRCS))

# File obj riêng cho từng thư viện
CALC_SRC = $(SRC_DIR)/calc.c
LOGGER_SRC = $(SRC_DIR)/logger.c
MAIN_SRC = $(SRC_DIR)/main.c

CALC_OBJ = $(OBJ_DIR)/calc.o
LOGGER_OBJ = $(OBJ_DIR)/logger.o
MAIN_OBJ = $(OBJ_DIR)/main.o

# Đầu ra
STATIC_LIB = $(LIB_DIR)/libcalc.a
SHARED_LIB = $(LIB_DIR)/liblogger.so
TARGET = $(BIN_DIR)/main

# all
all: $(TARGET)

# Build cả 2 thư viện
libs: $(STATIC_LIB) $(SHARED_LIB)

# Chỉ build static library
static: $(STATIC_LIB)

# Chỉ build shared library
shared: $(SHARED_LIB)

# Tạo static library (.a)
$(STATIC_LIB): $(CALC_OBJ) | $(LIB_DIR)
	$(AR) rcs $@ $^

# Tạo shared library (.so)
$(SHARED_LIB): $(LOGGER_OBJ) | $(LIB_DIR)
	$(CC) -shared $^ -o $@

# Tạo executable  để link với cả 2 thư viện
$(TARGET): $(MAIN_OBJ) $(STATIC_LIB) $(SHARED_LIB) | $(BIN_DIR)
	$(CC) $(MAIN_OBJ) -o $@ -L$(LIB_DIR) -lcalc -llogger -Wl,-rpath=$(LIB_DIR)

# Tạo .o từ .c
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c | $(OBJ_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

# Tạo thư mục
$(OBJ_DIR):
	mkdir -p $(OBJ_DIR)

$(LIB_DIR):
	mkdir -p $(LIB_DIR)

$(BIN_DIR):
	mkdir -p $(BIN_DIR)

# Chạy chương trình
run: $(TARGET)
	LD_LIBRARY_PATH=$(LIB_DIR) $(TARGET)

# clean
clean:
	rm -rf $(OBJ_DIR) $(LIB_DIR) $(BIN_DIR) app.log

# Rebuild = clean + all
rebuild: clean all

# Khai báo PHONY
.PHONY: all libs static shared run clean rebuild