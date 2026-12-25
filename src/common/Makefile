include ../../Makedefs


OBJS =	getopt.o filepart.o identify.o strtbl.o rtdb.o \
	munix.o literals.o alloc.o lconcat.o \
	strlcat.o strlcpy.o localely.o

common:		$(OBJS)

$(OBJS): ../h/define.h ../h/arch.h ../h/config.h ../h/cstructs.h \
	  ../h/typedefs.h ../h/mproto.h ../h/cpuconf.h

../h/arch.h:	infer.c
		$(CC) $(CFLAGS) -o infer infer.c
		./infer >../h/arch.h

identify.o: ../h/version.h

literals.o: ../h/esctab.h

rtdb.o: ../h/version.h icontype.h

lconcat.o: lconcat.nw
	nofake.sh -Rlconcat.c -olconcat.c plumbing.nw lconcat.nw
	$(CC) $(CFLAGS) -c -o lconcat.o lconcat.c

strlcat.o: strlcat.nw
	nofake.sh -Rstrlcat.c -ostrlcat.c plumbing.nw strlcat.nw
	$(CC) $(CFLAGS) -c -o strlcat.o strlcat.c

strlcpy.o: strlcpy.nw
	nofake.sh -Rstrlcpy.c -ostrlcpy.c plumbing.nw strlcpy.nw
	$(CC) $(CFLAGS) -c -o strlcpy.o strlcpy.c

localely.o: localely.nw
	nofake.sh -Rlocalely.c -olocalely.c plumbing.nw localely.nw
	$(CC) $(CFLAGS) -c -o localely.o localely.c
