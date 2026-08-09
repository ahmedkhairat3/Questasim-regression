#!/usr/bin/tclsh

# Check Current Library Occurence 
if {[file exists work]} {
    file delete -force work
}

# Create a Library
exec vlib work

# Check Log folder Occurence
if {[file exists log]} {
    file delete -force log
}

# Create Log folder
file mkdir log

# Compile modules and TB files 
if {[file exists src]} {
    exec vlog src/*.v >> log/results.log
    puts "Compilation is Done"
} else {
    puts "No src folder found"
    exit 
}

# Read the result log file and put the found tb inside a list to operate on them later
set first_pattern {Top level modules}
set second_pattern {(tb_\w+)}
set section_found 0
set tb_found 0
set tb_list [list]

set fread [open log/results.log r]

while {[gets $fread strline] >=0} {
    if {$section_found == 0} {
        if {[regexp $first_pattern $strline]} {
            set section_found 1
        }
    } else {
        if {[regexp $second_pattern $strline full_match tb_name]} {
            lappend tb_list $tb_name
            incr tb_found
    }        
    }

}
close $fread

# Simulate Found testbenches
foreach tb $tb_list {
    exec vsim -batch $tb -do "run -all;quit" > log/${tb}.log
}

# Finding Results line in each tb_log

set pattern {Total\s+Passed.*(\d+)\s+/\s+(\d+)}
set combined_pass 0
set combined_total 0

foreach t $tb_list {
    set log_h [open log/${t}.log r]
    while {[gets $log_h line] >=0} {
        if {[regexp $pattern $line full passed total]} {
            set count_pass($t) $passed
            set count_total($t) $total

            incr combined_pass $passed
            incr combined_total $total

            break
        }

    }
close $log_h  
}


# Final Statistics 

puts "============ Final Statistics =============="
puts "                                            "
foreach test_bench $tb_list {
    puts "======== Result for $test_bench =========="
    puts "TOTAL TESTCASES : $count_total($test_bench)"
    puts "PASSED TESTCASES : $count_pass($test_bench)"
    puts "FAILED TESTCASES : [expr $count_total($test_bench) - $count_pass($test_bench)]"
}

puts "                                            "
puts "============== Final Summary ==============="
puts "Total / Passed is $combined_total / $combined_pass"

    


