#include <stdio.h>
#include <string.h>

typedef int bool;
enum {false,true};

main(int argc,char *argv[])
{
	bool bAddNewLine = true;
	int i;

	if (argc > 1 && strcmp(argv[1],"-n") == 0)
	{
		bAddNewLine = false;
		++argv;
		--argc;
	}

	if (argc > 1)
	{
		for (i = 1; i < argc - 1; ++i)
		{
			fputs(argv[i],stdout);
			putchar(' ');
		}
		fputs(argv[i],stdout);
	}
	if (bAddNewLine)
	{
		putchar('\n');
	}
	return 0;
}
