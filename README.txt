============================================
 * CODE EXPLAINATION
============================================
1. Creating a library 
2. Compilation of all modules and tesbenches
3. Open the result log file stored in log/results.log
4. grepping on the section named " TOP MODULE " 
5. Taking all the testbenches and puting them in a list to operate on them later
6. Iterate on each TB, simulate it and store its logfile in log/[TB name ].log
7. Open each logfile and get the summary of passed vs total testcases.
8. Print the final statistics and final summary.


============================================
* DEPENDENCIES ACCORDING TO YOUR PROJECT
============================================
1. You may need to change library name 
2. You may need to change "src" name that occured inside the code according to your project files
3. Grepping pattern may be changed according to your log files


============================================
* DEPENDENCIES FOR THE PROJECT TO OPERATE
============================================
1. Tcl Interpreter (tclsh):
2. ModelSim / QuestaSim :