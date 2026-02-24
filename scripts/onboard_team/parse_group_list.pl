
while (<>) {
	chomp;
	($group,$descr) = split /\t/;
	print <<"End_Of_Data";
export GROUP_NAME='$group'
export GROUP_DESCR='$descr'
echo GROUP_NAME=\${GROUP_NAME}
echo GROUP_DESCR=\${GROUP_DESCR}
./create_iam_group.sh
End_Of_Data
}
