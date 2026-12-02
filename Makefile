CC = arm-none-eabi-gcc
NWLINK = node -r $(HOME)/nwpre.js $(HOME)/nwtools/node_modules/nwlink/bin/nwlink
BUILD_DIR = output/lite
OUT = Genumi_Lite
APP_NAME = Genumi Lite
SOURCES = src/main_lite.c src/meta.c src/engine.c src/kb.c src/dict.c
CFLAGS = -std=gnu99 $(shell $(NWLINK) eadk-cflags) -Os -Wall -Isrc -fdata-sections -ffunction-sections -DNW_APP_NAME='"$(APP_NAME)"'
LDFLAGS = -Wl,--relocatable -nostartfiles --specs=nano.specs -Wl,-e,main -Wl,-u,eadk_app_name -Wl,-u,eadk_app_icon -Wl,-u,eadk_api_level -Wl,--gc-sections
OBJ = $(addprefix $(BUILD_DIR)/,$(SOURCES:.c=.o))
.PHONY: build clean diagnostic
build: $(BUILD_DIR)/$(OUT).nwa
$(BUILD_DIR)/$(OUT).nwa: $(OBJ) $(BUILD_DIR)/icon.o
	$(CC) $(CFLAGS) $(LDFLAGS) $^ -o $@
$(BUILD_DIR)/%.o: %.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@
$(BUILD_DIR)/icon.o: genumi_visible.png
	@mkdir -p $(BUILD_DIR)
	$(NWLINK) png-icon-o $< $@
diagnostic:
	$(MAKE) build BUILD_DIR=output/test OUT=Test_EADK APP_NAME='Test EADK' SOURCES='src/diagnostic.c src/meta.c'
clean:
	rm -rf output
