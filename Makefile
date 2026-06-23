CC=gcc -std=c11
CFLAGS=-Wall -Wextra -Werror
LDFLAGS=-lncurses

SRCDIR=src
BINDIR=bin

TARGET=$(BINDIR)/pong $(BINDIR)/pong_interactive

all: $(TARGET)

$(BINDIR)/pong: $(SRCDIR)/pong.o $(SRCDIR)/pong_common.o
	$(CC) $(CFLAGS) $^ -o $@

$(BINDIR)/pong_interactive: $(SRCDIR)/pong_interactive.o $(SRCDIR)/pong_common.o
	$(CC) $(CFLAGS) $^ -o $@ $(LDFLAGS)

$(SRCDIR)%.o: $(SRCDIR)%.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -rf $(SRCDIR)/*.o $(BINDIR)/*

rebuild: clean all
