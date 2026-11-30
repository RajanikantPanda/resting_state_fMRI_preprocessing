#!/usr/bin/perl

# creates 214 binary masks from shen214 file provided by first argument

die "usage: make4Dmasks_shen214.pl shen\n" if @ARGV <2;
$shen=$ARGV[0];
$shen_name=$ARGV[1];
#system("mkdir $shen");
system "mkdir $shen_name";	

#system("mkdir shen214");

for ($t=1; $t<215; $t++){
    print("fslmaths $shen -thr $t -uthr $t -bin $t\n");
    system("fslmaths $shen -thr $t -uthr $t -bin $t; mv $t.nii.gz $shen_name/");
} 

