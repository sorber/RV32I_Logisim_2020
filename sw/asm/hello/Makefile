
TARGET_ROOT		:= hello
TARGET_NAME	 	:= $(TARGET_ROOT).elf
ROM_IMAGE_NAME 	:= rom.image
RAM_IMAGE_NAME 	:= ram.image
ROM_HEX_NAME 	:= rom.hex
RAM_HEX_NAME	:= ram.hex

RAM_SIZE_WORDS  := 1024
ROM_SIZE_WORDS 	:= 1024

OBJ_PATH 	= ./obj
BIN_PATH 	= ./bin
UTILS_PATH 	= ../../utils
LINK_SCRIPT = ../../buildenv/linker/smallriscv_logi.ld

TARGET 		:= $(BIN_PATH)/$(TARGET_NAME)
ROM_IMAGE 	:= $(BIN_PATH)/$(ROM_IMAGE_NAME)
RAM_IMAGE 	:= $(BIN_PATH)/$(RAM_IMAGE_NAME)
ROM_HEX		:= $(BIN_PATH)/$(ROM_HEX_NAME)
RAM_HEX 	:= $(BIN_PATH)/$(RAM_HEX_NAME)

CC 			:= riscv64-unknown-elf-gcc
OBJCPY 		:= riscv64-unknown-elf-objcopy
CCFLAGS 	:= -nostdlib -march=rv32i -mabi=ilp32 -mno-relax -T $(LINK_SCRIPT)
PYTHON 		:= python3

.PHONY: makedirs image all clean
default: all


$(OBJ_PATH)/$(TARGET_ROOT).o: $(TARGET_ROOT).S
	@echo "\nAssembling ($< -> $@)"
	$(CC) $(CCFLAGS) -c -o $@ $<

$(BIN_PATH)/$(TARGET_NAME): $(OBJ_PATH)/$(TARGET_ROOT).o
	@echo "\nLinking ($< -> $@)"
	$(CC) $(CCFLAGS) -o $@ $< 



makedirs:
	@echo "\nBuilding object and bin directories."
	@mkdir -p $(BIN_PATH) $(OBJ_PATH)


image: $(TARGET)
	@echo "\nBuilding image (hex) files for use in logisim."
	$(OBJCPY) --only-section=.text -O binary $(TARGET) $(ROM_IMAGE)
	$(OBJCPY) --remove-section=.text -O binary $(TARGET) $(RAM_IMAGE)
	$(PYTHON) $(UTILS_PATH)/img2hex.py $(ROM_IMAGE) $(ROM_HEX) $(ROM_SIZE_WORDS) --logisim
	$(PYTHON) $(UTILS_PATH)/img2hex.py $(RAM_IMAGE) $(RAM_HEX) $(RAM_SIZE_WORDS) --logisim


all: makedirs $(TARGET) image


clean:
	@echo "\nCleaning (removing obj and bin directories)"
	rm -rf ${OBJ_PATH} ${BIN_PATH}
