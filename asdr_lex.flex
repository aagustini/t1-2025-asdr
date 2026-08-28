%%

%{
  private AsdrSample yyparser;

  public Yylex(java.io.Reader r, AsdrSample yyparser) {
    this(r);
    this.yyparser = yyparser;
  }


%} 

%integer
%line
%char

WHITE_SPACE_CHAR=[\n\r\ \t\b\012]

%%

"$TRACE_ON"   { yyparser.setDebug(true); }
"$TRACE_OFF"  { yyparser.setDebug(false); }

"while"	 	{ return AsdrSample.WHILE; }
"if"		{ return AsdrSample.IF; }
"else"		{ return AsdrSample.ELSE; }
"fi"		{ return AsdrSample.FI; }

"void" { return AsdrSample.VOID; }
"int"  { return AsdrSample.INT; }
"double" { return AsdrSample.DOUBLE; }
"boolean" { return AsdrSample.BOOLEAN; }

[:jletter:][:jletterdigit:]* { return AsdrSample.IDENT; }  

[0-9]+ 	{ return AsdrSample.NUM; }

"{" |
"}" |
";" |
"(" |
")" |
"+" |
"-" |
"*" |
"/" |
"="    	{ return yytext().charAt(0); } 

// Faltou o void

[0-9]+ { return AsdrSample.INT; } // Tem que arrumar esse int, pq ele deve aceitar apenas numero entre -2.147.483.648 até 2.147.483.647

"true" | "false" { return AsdrSample.BOOLEAN; }

[0-9]+\.[0-9]+ { return AsdrSample.DOUBLE; }


{WHITE_SPACE_CHAR}+ { }

. { System.out.println("Erro lexico: caracter invalido: <" + yytext() + ">"); }
