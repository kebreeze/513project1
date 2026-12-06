/* cap input rows for the captured run */
options obs=100;
/* column names with blanks, as in the original workbook */
options validvarname=any;

/* stand-in for the WorldDevelopmentIndicators.xlsx sheet: same columns, a small sample */
data work.mock_wdi_raw;
  length 'Country Name'n $30 'Country Code'n $3 'Indicator Name'n $60 'Indicator Code'n $20;
  infile datalines dlm='|';
  input 'Country Name'n $ 'Country Code'n $ 'Indicator Name'n $ 'Indicator Code'n $ Year Value;
  datalines;
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1960|20000.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1965|20900.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1970|21800.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1975|21800.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1979|22700.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1981|23600.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1985|23600.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1990|24500.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1995|25400.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1999|25400.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2000|26300.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2005|27200.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2010|27200.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2015|28100.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2016|29000.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2018|29000.00
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1960|8.00
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1965|8.49
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1970|8.98
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1975|8.86
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1979|9.35
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1981|9.84
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1985|9.73
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1990|10.22
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1995|10.70
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1999|10.59
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2000|11.08
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2005|11.57
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2010|11.46
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2015|11.94
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2016|12.43
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2018|12.32
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1960|60.00
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1965|63.02
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1970|66.04
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1975|67.56
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1979|70.58
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1981|73.60
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1985|75.12
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1990|78.14
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1995|81.16
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1999|82.68
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2000|85.70
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2005|88.72
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2010|90.24
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2015|93.26
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2016|96.28
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2018|97.80
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1960|23000.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1965|23990.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1970|24980.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1975|25070.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1979|26060.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1981|27050.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1985|27140.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1990|28130.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1995|29120.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1999|29210.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2000|30200.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2005|31190.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2010|31280.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2015|32270.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2016|33260.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2018|33350.00
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1960|9.20
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1965|9.73
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1970|10.26
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1975|10.19
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1979|10.72
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1981|11.26
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1985|11.19
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1990|11.72
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1995|12.25
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1999|12.18
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2000|12.71
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2005|13.24
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2010|13.17
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2015|13.71
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2016|14.24
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2018|14.17
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1960|69.00
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1965|72.40
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1970|75.80
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1975|77.69
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1979|81.09
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1981|84.49
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1985|86.39
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1990|89.79
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1995|93.18
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1999|95.08
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2000|98.48
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2005|101.88
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2010|103.78
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2015|107.17
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2016|110.57
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2018|112.47
;
run;
libname Project1 './';
data Project1.worldDI; set work.mock_wdi_raw; run;
