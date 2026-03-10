#*******************************************************************************
#
# License:
# This software was developed at the National Institute of Standards and
# Technology (NIST) by employees of the Federal Government in the course
# of their official duties. Pursuant to title 17 Section 105 of the
# United States Code, this software is not subject to copyright protection
# and is in the public domain. NIST assumes no responsibility  whatsoever for
# its use by other parties, and makes no guarantees, expressed or implied,
# about its quality, reliability, or any other characteristic.
#
# This software has been determined to be outside the scope of the EAR
# (see Part 734.3 of the EAR for exact details) as it has been created solely
# by employees of the U.S. Government; it is freely distributed with no
# licensing requirements; and it is considered public domain.  Therefore,
# it is permissible to distribute this software as a free download from the
# internet.
#
# ******************************************************************************
#
# Makefile to build mindtct binary. Skips build/install when OpenJP2 is
# enabled but libopenjp2.a was not built (e.g. cmake not installed).
#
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
