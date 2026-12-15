#
#   module  : makefile
#   version : 1.10
#   date    : 12/12/26
#
.POSIX:
.SUFFIXES:
.SUFFIXES: .c .o .joy

PROG   = fib
CC     = gcc
CFLAGS = -I/usr/include/gc -O3 -Wall -Wextra -pedantic -Werror -Wno-unused-parameter
HDRS   = globals.h
OBJS   = $(PROG).o main.o writ.o print.o

$(PROG): prep $(OBJS)
	$(CC) -o$@ $(OBJS) -lm -lgc

$(OBJS): $(HDRS)

prep:
	sh prim.sh .
	sh defs.sh .
	sh deps.sh .

.c.o:
	$(CC) $(CFLAGS) -c $<

.joy.c:
	./joy -c $<

clean:
	rm -f *.o
