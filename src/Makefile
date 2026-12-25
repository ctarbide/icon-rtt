#  icon-rtt source Makefile, normally used only for cleanup.


what:
	@echo "What do you want to make?"

Clean Pure:
	cd common;	rm -f *.o *.exe infer
	cd rtt;		rm -f *.o *.exe rtt
# force full rebuild
	touch -c h/define.h
	rm -f h/arch.h
