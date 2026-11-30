#!/usr/bin/perl

# creates 214 timecourses from the 214 shen binary masks on the filtered data
# NOTE:
#    execute from melodic main directory
# .. assumes that shen binary masks are in subdir shen214/
#    and named 1...214.nii.gz

die "usage: maketimecourses_rev_shen214.pl datafile tcdir\n" if @ARGV <3;
$data=$ARGV[0];
$tcdir=$ARGV[1];
$shen=$ARGV[2];
# make timecourse directory
system("mkdir $tcdir");

for ($t=1; $t<215; $t++){
    $arg="fslmeants -i $data -m $shen/$t -o ".$tcdir."/$t.txt --transpose";
    print($arg."\n");
    system($arg);
} 

