# ******************************************************************************
# Makefile to build nfseg binary. Skips build/install when OpenJP2 is
# enabled but libopenjp2.a was not built (e.g. cmake not installed).
# ******************************************************************************
bins:
	@( \
		for program in $(PROGRAMS); do \
			if [ "$(NBIS_OPENJP2_FLAG)" = "-D__NBIS_OPENJP2__" ] && [ ! -f $(EXPORTS_LIB_DIR)/libopenjp2.a ]; then \
				echo "Skipping $$program (libopenjp2.a not built; install cmake and run 'make config' to build openjp2)."; \
			else \
				echo "Start: Compiling $$program binary...."; \
				(cd $(DIR_SRC_BIN)/$$program && $(MAKE) it) || exit 1; \
				echo "End: Compiling $$program binary."; \
			fi; \
		done;\
	);
#
config:
	@( \
		for program in $(PROGRAMS); do \
			(cd $(DIR_SRC_BIN)/$$program && $(MAKE) config) || exit 1; \
		done;\
	);
#
install:
	@( \
		for program in $(PROGRAMS); do \
			if [ "$(NBIS_OPENJP2_FLAG)" = "-D__NBIS_OPENJP2__" ] && [ ! -f $(EXPORTS_LIB_DIR)/libopenjp2.a ]; then \
				:; \
			else \
				(cd $(DIR_SRC_BIN)/$$program && $(MAKE) install) || exit 1; \
			fi; \
		done;\
	);
#
clean:
	@( \
		for program in $(PROGRAMS); do \
			(cd $(DIR_SRC_BIN)/$$program && $(MAKE) clean) || exit 1; \
		done;\
	);
#
catalog:
	@( \
		for program in $(PROGRAMS); do \
			(cd $(DIR_SRC_BIN)/$$program && $(MAKE) catalog) || exit 1; \
		done;\
	);
#
