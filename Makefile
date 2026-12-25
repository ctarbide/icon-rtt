#  Makefile for icon-rtt


#  configuration parameters
name=unspecified


##################################################################
#
# Default targets.

All:	src/rtt/rtt

config/$(name)/status src/h/define.h:
	:
	: To configure icon-rtt, run
	:
	:	make Configure name=xxxx
	:
	: where xxxx is one of
	:
	@cd config; ls -d `find * -type d -prune -print`
	:
	@exit 1


##################################################################
#
# Code configuration.


# Configure the code for a specific system.

Configure:	config/$(name)/status
		$(MAKE) Pure >/dev/null
		cd config; sh setup.sh $(name) NoGraphics


# Get the status information for a specific system.

Status:
		@cat config/$(name)/status


##################################################################
#
# Compilation.


# The run-time translator: rtt.

src/rtt/rtt: src/h/define.h
		uname -a
		pwd
		cd src/common;		$(MAKE)
		cd src/rtt;		$(MAKE)

# Common components.

Common:		src/h/define.h
		cd src/common;		$(MAKE)
		cd src/rtt;		$(MAKE)

##################################################################
#
# Cleanup.
#
# "make Clean" removes intermediate files, leaving executables and library.
# "make Pure"  also removes binaries and configured files.

Clean:
		touch Makedefs
		cd src;			$(MAKE) Clean

Pure:
		touch Makedefs
		rm -rf bin/[abcdefghijklmnopqrstuvwxyz]*
		cd src;			$(MAKE) Pure
		cd config; 		$(MAKE) Pure
