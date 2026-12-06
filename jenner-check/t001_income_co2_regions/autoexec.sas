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
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1965|20000.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1975|20900.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1985|21800.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1995|21800.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2002|22700.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2010|23600.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2016|23600.00
European Union|EUU|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2018|24500.00
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1965|8.00
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1975|8.49
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1985|8.98
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1995|8.86
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2002|9.35
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2010|9.84
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2016|9.73
European Union|EUU|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2018|10.22
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1965|60.00
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1975|63.02
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1985|66.04
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1995|67.56
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2002|70.58
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2010|73.60
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2016|75.12
European Union|EUU|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2018|78.14
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1965|23000.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1975|23990.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1985|24980.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1995|25070.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2002|26060.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2010|27050.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2016|27140.00
East Asia & Pacific|EAS|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2018|28130.00
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1965|9.20
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1975|9.73
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1985|10.26
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1995|10.19
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2002|10.72
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2010|11.26
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2016|11.19
East Asia & Pacific|EAS|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2018|11.72
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1965|69.00
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1975|72.40
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1985|75.80
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1995|77.69
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2002|81.09
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2010|84.49
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2016|86.39
East Asia & Pacific|EAS|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2018|89.79
High income|HIC|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1965|26000.00
High income|HIC|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1975|27080.00
High income|HIC|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1985|28160.00
High income|HIC|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1995|28340.00
High income|HIC|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2002|29420.00
High income|HIC|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2010|30500.00
High income|HIC|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2016|30680.00
High income|HIC|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2018|31760.00
High income|HIC|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1965|10.40
High income|HIC|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1975|10.97
High income|HIC|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1985|11.55
High income|HIC|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1995|11.52
High income|HIC|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2002|12.10
High income|HIC|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2010|12.67
High income|HIC|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2016|12.65
High income|HIC|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2018|13.22
High income|HIC|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1965|78.00
High income|HIC|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1975|81.78
High income|HIC|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1985|85.55
High income|HIC|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1995|87.83
High income|HIC|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2002|91.60
High income|HIC|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2010|95.38
High income|HIC|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2016|97.66
High income|HIC|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2018|101.43
Lower middle income|LMC|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1965|29000.00
Lower middle income|LMC|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1975|30170.00
Lower middle income|LMC|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1985|31340.00
Lower middle income|LMC|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|1995|31610.00
Lower middle income|LMC|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2002|32780.00
Lower middle income|LMC|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2010|33950.00
Lower middle income|LMC|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2016|34220.00
Lower middle income|LMC|Adjusted net national income per capita (current US$)|NY.ADJ.NNTY.PC.CD|2018|35390.00
Lower middle income|LMC|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1965|11.60
Lower middle income|LMC|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1975|12.22
Lower middle income|LMC|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1985|12.84
Lower middle income|LMC|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|1995|12.85
Lower middle income|LMC|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2002|13.47
Lower middle income|LMC|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2010|14.09
Lower middle income|LMC|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2016|14.11
Lower middle income|LMC|CO2 emissions (metric tons per capita)|EN.ATM.CO2E.PC|2018|14.72
Lower middle income|LMC|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1965|87.00
Lower middle income|LMC|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1975|91.15
Lower middle income|LMC|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1985|95.31
Lower middle income|LMC|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|1995|97.96
Lower middle income|LMC|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2002|102.12
Lower middle income|LMC|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2010|106.27
Lower middle income|LMC|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2016|108.92
Lower middle income|LMC|Urban population (% of total population)|SP.URB.TOTL.IN.ZS|2018|113.08
;
run;
libname Project1 './';
data Project1.worldDI; set work.mock_wdi_raw; run;
