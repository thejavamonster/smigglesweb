
SUBDIR := myos
OS_DIR := ../smiggles/myos
DOCS := docs

.PHONY: all run clean deploy

all:
	$(MAKE) -C $(SUBDIR) all

run:
	$(MAKE) -C $(SUBDIR) run

clean:
	$(MAKE) -C $(SUBDIR) clean

deploy:
	@test -f $(OS_DIR)/smiggles.iso || (echo "Smiggles ISO not found"; exit 1)
	@test -f $(OS_DIR)/hdd.img || (echo "Smiggles HDD image not found"; exit 1)
	cp $(OS_DIR)/smiggles.iso $(DOCS)/smiggles.iso
	cp $(OS_DIR)/hdd.img $(DOCS)/hdd.img
	git add docs/smiggles.iso docs/hdd.img
	git commit -m "Update Smiggles web demo"
	git push origin HEAD
