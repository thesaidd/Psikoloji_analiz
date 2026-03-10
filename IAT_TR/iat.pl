#!/usr/local/bin/perl
use Tk;
use Encode;  # Import the Encode module
# use utf8;
use Tk::ROText;
use Tk::JPEG;
use Tk::PNG;
use Tk::BrowseEntry;
use Tk::ProgressBar;
use Time::HiRes qw( time );
my $mw = new MainWindow;
open IN0, "giris.txt" || (die "list.txt");
open IN1, "list.txt" || (die "list.txt");
open IN2, "test_terimleri.txt" || (die "list.txt");
open IN3, "text.txt" || (die "list.txt");
 open OUT, ">>iatresults_bulk.txt" || (die "iatresults.txt");
 open OUT1, ">>iatresults_error_free.txt" || (die "iatresults.txt");
 open TAL1, "talimat1.txt" || (die "list.txt");
 open TAL2, "talimat2.txt" || (die "list.txt");
 open TAL3, "talimat3.txt" || (die "list.txt");
 open TAL4, "talimat4.txt" || (die "list.txt");
 open TAL5, "talimat5.txt" || (die "list.txt");
 open TAL6, "talimat6.txt" || (die "list.txt");
 open TAL7, "talimat7.txt" || (die "list.txt");
#MAINWINDOW 

@giris=<IN0>;

$termcount = 0;
foreach $giris1 (@giris){
# 	chomp $giris1;
	$giris_1[$termcount]= decode('utf-8', $giris1);
	$termcount++;
}

 @number_calls=<IN1>;
foreach  $number_call(@number_calls){
	chomp $number_call;
($first, $second) = split /\t/, $number_call;

$listofnumbers{$first} = decode('utf-8', $second);

}
@terms=<IN2>;
$termcount = 0;
foreach $term (@terms){
	chomp $term;
	$term_select[$termcount]= decode('utf-8', $term);
	$termcount++;
}

my @label_texts=<IN3>;
$termcount = 0;
foreach $label_text (@label_texts){
	chomp $label_text;
	$label_text[$termcount]= decode('utf-8', $label_text);
	$termcount++;
}
$termcount = 0;
# TALIMATLAR
my @talimat1=<TAL1>;
foreach $talimat1text (@talimat1){
# 	chomp $talimat1text;
	$talimat_1[$termcount]= decode('utf-8', $talimat1text);
	$termcount++;
}
$termcount = 0;
my @talimat2=<TAL2>;
foreach $talimat2text (@talimat2){
# 	chomp $talimat2text;
	$talimat_2[$termcount]= decode('utf-8', $talimat2text);
	$termcount++;
}
$termcount = 0;
my @talimat3=<TAL3>;
foreach $talimat3text (@talimat3){
# 	chomp $talimat3text;
# $new_print= decode('utf-8', $term_select[4]);
#  $talimat3text =~ s/ZZZZZZ/"$new_print"/g;
	$talimat_3[$termcount]= decode('utf-8', $talimat3text);
	
	$termcount++;
}

$termcount = 0;
my @talimat4=<TAL4>;
foreach $talimat4text (@talimat4){
# 	chomp $talimat4text;
	$talimat_4[$termcount]= decode('utf-8', $talimat4text);
	$termcount++;
}

$termcount = 0;
my @talimat5=<TAL5>;
foreach $talimat5text (@talimat5){
# 	chomp $talimat5text;
	$talimat_5[$termcount]= decode('utf-8', $talimat5text);
	$termcount++;
}

$termcount = 0;
my @talimat6=<TAL6>;
foreach $talimat6text (@talimat6){
# 	chomp $talimat6text;
	$talimat_6[$termcount]= decode('utf-8', $talimat6text);
	$termcount++;
}

$termcount = 0;
my @talimat7=<TAL7>;
foreach $talimat7text (@talimat7){
# 	chomp $talimat7text;
	$talimat_7[$termcount]= decode('utf-8', $talimat7text);
	$termcount++;
}


@months = qw( Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec );
@days = qw(Sun Mon Tue Wed Thu Fri Sat Sun);
my $w = $mw->screenwidth;
my $h = $mw->screenheight;
$mw->overrideredirect (1);
$mw->MoveToplevelWindow (0,0);
$mw->geometry (join('x',$w,$h));
# print $righttop, "ercan";
$length_0= $term_select[0];
$length_1= $term_select[1];
$length_2= $term_select[2];
$length_3= $term_select[3];
$length_4= $term_select[4];
$righttop = $w-($w/11);
# print $righttop;
# $righttop = $w-375;
$righttopkt = $w-($w/11);
$righttopkt = $righttopkt - (18*(length $term_select[4]));
$righttopdb = $w-($w/11);
# MAINSCREEN


$mw->title("IAT_TR");
# $frame2 = $mw->Frame(-borderwidth => 2, -relief => 'groove')->place(-x=>675,-y=>450)  ;
$mw->configure( -background => "Black");
# $title = $mw -> Label(-text=>"IAT",  -background => 'Black', -foreground => 'Green', -font => ['courier', '10', 'italic']) -> place(-x=>0,-y=>0);

#CHROMOSOME SELECTION
# $titleCHR = $mw -> Label(-text=>"OPSiYONLAR",-background => 'Black', -foreground => 'White', -font => ['courier', '12', 'bold', 'italic']) ->place(-x=>10,-y=>50);

#ISTART **************************************************
$date = localtime();
print OUT "\n\nTarih:	$date\n";
print OUT1 "\n\nTarih:	$date\n";

    
  
    $genderselect= $term_select[1];
    $timepass = 4000;
    $pos= 1;
    $tm = "tm1.txt";

# $girislab = $mw ->Label(-text => "$tm", -background => "Black")->pack(-pady => 20);
# $girislab = $mw ->Label(-text => "@giris_1",-font => ['courier', '20', 'bold'], -background => "Black", -foreground => 'White')->pack(-pady => 150);

# $giris = $mw->Photo(-file => "giris.gif");
# $girislab= $mw ->Label(-text => "TEXT", -font => ['courier'], -background => 'Black', -foreground => 'Red')->pack(-pady => 20);   
$girislab= $mw ->Label(-text => "@giris_1", -background => "Black", -foreground => 'White', -font => ['courier', '12'])->pack(-pady => 150);              
#                    $but1 ->select();                  
                   
#ISMEAR **************************************************

 $mw->bind('<Key-space>' => \&back);
# $mw->bind('<Key-q>' => \&toplevels20);

$mw->bind('<Control-Alt-Key-k>' => \&settings);
 
 $slab = $mw->Label(-text => "ID NO:", -font => ['courier'], -background => 'Black', -foreground => 'Red')->place(-x=>600,-y=>572);
$stab = $mw->Entry(-textvariable => \$studentID, -width=>15, -validatecommand=>sub{
    return 0  unless $_[0]=~/^\d+$/;
    1;print $studentID;}) -> place(-x=>670,-y=>575);
    $slabnick = $mw->Label(-text => "RUMUZ:", -font => ['courier'], -background => 'Black', -foreground => 'Red')->place(-x=>600,-y=>600);
$stabnick = $mw->Entry(-textvariable => \$nickname, -width=>55, -validatecommand=>sub{
    return "empty"  unless $_[0]=~/^\w/;
    1;print $nickname;}) -> place(-x=>670,-y=>600);
    
$gruplab = $mw->Label(-text => "GR  :", -font => ['courier', '12', 'bold'],-font => ['courier', '14', 'bold'], 
	-background => 'Black', -foreground => 'Red')->place(-x=>600,-y=>625);

my $gruptab = $mw ->BrowseEntry(  
    -state => 'readonly',
#     -autolistwidth => '1',
		-listheight => '10',
	-variable => \$grupid,
	-listwidth => 35,
    -justify => 'left',
    )->place(-x=>670,-y=>625);
    
#     $gruptab -> insert("A","B","C");\x{15e}
    $gruptab->insert("end", "A");
    $gruptab->insert("end", "B");
    $gruptab->insert("end", "C");
    $gruptab->insert("end", "D");
    $gruptab->insert("end", "E");
    $gruptab->insert("end", "F");
    $gruptab->insert("end", "G");
    $gruptab->insert("end", "H");
    $gruptab->insert("end", "I");
    $gruptab->insert("end", "J");
   
# my $tab = $mw ->BrowseEntry(  
#     -state => 'readonly',
# #     -autolistwidth => '1',
# 		-listheight => '30',
# 	-variable => \$studentID,
# 	-listwidth => 35,
# 
#     -justify => 'left',
#     )->place(-x=>600,-y=>500);
#     
#     $tab -> insert(((0 .. 30)));
#  $mw ->update;
START:	
 sub settings{
   $timepass = 4;
 	
$setting = $mw -> Toplevel();
my $w = $setting->screenwidth;
my $h = $setting->screenheight;
$setting->overrideredirect (1);
$setting->MoveToplevelWindow (0,0);
$setting->geometry (join('x',$w,$h));

# $mw->bind('<Key-space>' => \&toplevels2);
# $mw->bind('<Key-e>' => \&toper1); 
$setting->title("1");
$setting->configure( -background => "Black");
$settingstab = $setting->Label(-text => "AYARLAR", -foreground => 'Red',
         -background => "Black",-font => ['courier', '20', 'bold'],
)->place(-x=>300,-y=>125);
$positiontab = $setting->Label(-text => "KONUM:", -foreground => 'Red',
         -background => "Black",-font => ['courier', '14', 'bold'],
)->place(-x=>300,-y=>175);


$position1 = $setting->Checkbutton(-text => "1", -foreground => 'Black',
         -background => "White",
        -command=> \&selectpos1,

)->place(-x=>400,-y=>175); 

$position2 = $setting->Checkbutton(-text => "2",-foreground => 'Black', 
         -background => "White",
        -command=> \&selectpos2,
)->place(-x=>500,-y=>175);  
 $position1 ->select();
                                       
$manuplationtab = $setting->Label(-text => "TM   :",-foreground => 'Red', 
         -background => "Black",-font => ['courier', '14', 'bold'],
)->place(-x=>300,-y=>225);   
$manuplation1 = $setting->Checkbutton(-text => "1",-foreground => 'Black', 
         -background => "White",
        -command=> \&selecttm1,
)->place(-x=>400,-y=>225);  
$manuplation2 = $setting->Checkbutton(-text => "2", -foreground => 'Black',
         -background => "White",
        -command=> \&selecttm2,
)->place(-x=>500,-y=>225);

$manuplation3 = $setting->Checkbutton(-text => "3", -foreground => 'Black',
         -background => "White",
        -command=> \&selecttm3,
)->place(-x=>600,-y=>225);
$manuplation4 = $setting->Checkbutton(-text => "4", -foreground => 'Black',
         -background => "White",
        -command=> \&selecttm4,
)->place(-x=>700,-y=>225);
$manuplation5 = $setting->Checkbutton(-text => "5", -foreground => 'Black',
         -background => "White",
        -command=> \&selecttm5,
)->place(-x=>800,-y=>225);
$manuplation6 = $setting->Checkbutton(-text => "6", -foreground => 'Black',
         -background => "White",
        -command=> \&selecttm6,
)->place(-x=>900,-y=>225);

$manuplation7 = $setting->Checkbutton(-text => "7", -foreground => 'Black',
         -background => "White",
        -command=> \&selecttm7,
)->place(-x=>1000,-y=>225);

# 
# $manuplation8 = $setting->Checkbutton(-text => "TM YOK", -foreground => 'Black',
#          -background => "White",
#         -command=> \&selecttm8,
# )->place(-x=>1100,-y=>225);



$manuplation1 ->select();

$commatab = $setting->Label(-text => 'AYRAC:',-foreground => 'Red', 
         -background => "Black",-font => ['courier', '14', 'bold'],
)->place(-x=>300,-y=>275);   
$comma1 = $setting->Checkbutton(-text => "NOKTA",-foreground => 'Black', 
         -background => "White",
        -command=> \&selectcomma1,
)->place(-x=>400,-y=>275);  
$comma2 = $setting->Checkbutton(-text => "ViRGUL", -foreground => 'Black',
         -background => "White",
        -command=>  \&selectcomma2,
)->place(-x=>500,-y=>275);
$comma2 ->select();

sub selectcomma1 {
	
	 $comma2 ->deselect();

$sign = "dot";
	}
sub selectcomma2 {
	
	 $comma1 ->deselect();

$sign = "comma";
	}
	
	
	
	

sub selectpos1 {
	
	 $position2 ->deselect();

$pos = 1;
	}

	sub selectpos2 {
	$position1 ->deselect();

$pos = 2;
	}
	
	sub selecttm1 {
	$manuplation2 ->deselect();
	$manuplation3 ->deselect();
	$manuplation4 ->deselect();
	$manuplation5 ->deselect();
	$manuplation6 ->deselect();
	$manuplation7 ->deselect();
# 	$manuplation8 ->deselect();
$tm = "tm1.txt";
		 
$genderselectp = 2;
if (($genderselect eq $term_select[2])&&($tm !~ /_/g)){
	 $tm =~ s/\.txt/_1.txt/g;
 }
	}
		sub selecttm2 {
	$manuplation1 ->deselect();
	$manuplation3 ->deselect();
	$manuplation4 ->deselect();
	$manuplation5 ->deselect();
	$manuplation6 ->deselect();
	$manuplation7 ->deselect();
# 	$manuplation8 ->deselect();
$tm = "tm2.txt";
if (($genderselect eq $term_select[2])&&($tm !~ /_/g)){
	 $tm =~ s/\.txt/_1.txt/g;
 }
	}
	sub selecttm3 {
	$manuplation1 ->deselect();
	$manuplation2 ->deselect();
	$manuplation4 ->deselect();
	$manuplation5 ->deselect();
	$manuplation6 ->deselect();
	$manuplation7 ->deselect();
# 	$manuplation8 ->deselect();
$tm = "tm3.txt";
if (($genderselect eq $term_select[2])&&($tm !~ /_/g)){
	 $tm =~ s/\.txt/_1.txt/g;
 }
	}
		sub selecttm4 {
	$manuplation1 ->deselect();
	$manuplation2 ->deselect();
	$manuplation3 ->deselect();
	$manuplation5 ->deselect();
	$manuplation6 ->deselect();
	$manuplation7 ->deselect();
# 	$manuplation8 ->deselect();
$tm = "tm4.txt";
if (($genderselect eq $term_select[2])&&($tm !~ /_/g)){
	 $tm =~ s/\.txt/_1.txt/g;
 }
	}
		sub selecttm5 {
	$manuplation1 ->deselect();
	$manuplation2 ->deselect();
	$manuplation3 ->deselect();
	$manuplation4 ->deselect();
	$manuplation6 ->deselect();
	$manuplation7 ->deselect();
# 	$manuplation8 ->deselect();
$tm = "tm5.txt";
if (($genderselect eq $term_select[2])&&($tm !~ /_/g)){
	 $tm =~ s/\.txt/_1.txt/g;
 }
	}
		sub selecttm6 {
	$manuplation1 ->deselect();
	$manuplation2 ->deselect();
	$manuplation3 ->deselect();
	$manuplation4 ->deselect();
	$manuplation5 ->deselect();
	$manuplation7 ->deselect();
# 	$manuplation8 ->deselect();
$tm = "tm6.txt";
if (($genderselect eq $term_select[2])&&($tm !~ /_/g)){
	 $tm =~ s/\.txt/_1.txt/g;
 }
	}
			sub selecttm7 {
	$manuplation1 ->deselect();
	$manuplation2 ->deselect();
	$manuplation3 ->deselect();
	$manuplation4 ->deselect();
	$manuplation5 ->deselect();
	$manuplation6 ->deselect();
# 	$manuplation8 ->deselect();
$tm = "tm7.txt";
if (($genderselect eq $term_select[2])&&($tm !~ /_/g)){
		 
	 $tm =~ s/\.txt/_1.txt/g;
 }
	}
	
# 		sub selecttm8 {
# 	$manuplation1 ->deselect();
# 	$manuplation2 ->deselect();
# 	$manuplation3 ->deselect();
# 	$manuplation4 ->deselect();
# 	$manuplation5 ->deselect();
# 	$manuplation6 ->deselect();
# 	$manuplation7 ->deselect();
# $tm = "yok";
# 	}
	
	
	
	
	
	
	

$timepasslab = $setting->Label(-text => "MAKSiMUM BEKLEME:", -font => ['courier', '12', 'bold'],-font => ['courier', '14', 'bold'], 
	-background => 'Black', -foreground => 'Red')->place(-x=>300,-y=>325);

my $timepasstab = $setting ->BrowseEntry(  
    -state => 'readonly',
#     -autolistwidth => '1',
		-listheight => '10',
	-variable => \$timepass,
	-listwidth => 35,
    -justify => 'left',
    )->place(-x=>500,-y=>325);
    
    $timepasstab -> insert(((0 .. 10)));


$gendertab = $setting->Label(-text => 'TEST  :',-foreground => 'Red', 
         -background => "Black",-font => ['courier', '14', 'bold'],
)->place(-x=>300,-y=>375);   
$gender1 = $setting->Checkbutton(-text => "$term_select[0]-$term_select[1]",-foreground => 'Black', 
         -background => "White",
        -command=> \&selectgender1,
)->place(-x=>400,-y=>375);  
$gender2 = $setting->Checkbutton(-text => "$term_select[0]-$term_select[2]", -foreground => 'Black',
         -background => "White",
        -command=>  \&selectgender2,
)->place(-x=>600,-y=>375);
$gender1 ->select();

sub selectgender1 {
	
	 $gender2 ->deselect();

$genderselect = $term_select[1];
$genderselectp = 1;
	}
sub selectgender2 {
	
	 $gender1 ->deselect();
	 if ($tm !~ /_/g){
	 	 $tm =~ s/\.txt/_1.txt/g;
 	 }	 
$genderselectp = 2;

$genderselect = $term_select[2];
$righttop = $w-230;
	}
$kapat = $setting->Button
    (-text => "ANA MENU",
    -font => ['courier', '14', 'bold'],
    -background => 'black',
    -borderwidth => '5',
    -foreground => 'Red',

 
     -command => sub {  destroy $setting;
     $timepass = $timepass*1000;
     $mw ->update;
	     
	     })->place(-x=>500,-y=>450);

 } 

    
     
 	

# **************************************************
# **************************************************
# ********************FIRST*************************
# **************************************************
# **************************************************

sub back{
# 	$term_select_print = decode('utf-8', $term_select[0]);
# 	$genderselect_print= decode('utf-8', $genderselect);
	$timepassp = $timepass/1000;
	$mw->bind('<Control-Alt-Key-k>' => sub{});
	$num = $studentID % 2;
	print OUT "ID NO:\t$studentID ";
	if ($num == 1) { 
	print OUT '(TEK)', "\n";
	}elsif ($num == 0){
		print OUT '(ÇiFT)', "\n";
	}
	print OUT "RUMUZ:\t$nickname\n";
	print OUT "GRUP ID:\t$grupid\n";
	print OUT 'TEST:',"\t","$term_select[0]",'-', "$genderselect","\n";
	print OUT "TM:\t$tm\n";
	print OUT "TM POZISYON:\t$pos\n";
	print OUT "MAKSiMUM BEKLEME:\t$timepassp sn\n";
	print OUT "IAT VERiLERi\n\n";

	
	print OUT1 "ID NO:\t$studentID ";
	if ($num == 1) { 
	print OUT1 '(TEK)', "\n";
	}elsif ($num == 0){
		print OUT1 '(ÇiFT)', "\n";
	}
	print OUT1 "RUMUZ:\t$nickname\n";
	print OUT1 "GRUP ID:\t$grupid\n";
	print OUT1 'TEST:',"\t","$term_select[0]",'-', "$genderselect","\n";
	print OUT1 "TM:\t$tm\n";
	print OUT1 "TM POZISYON:\t$pos\n";
	print OUT1 "MAKSiMUM BEKLEME:\t$timepassp sn\n";
	print OUT1 "IAT VERiLERi\n";
	
	
if ($num == 1) { 
	print "TEK";
	}elsif ($num == 0){
		print "CIFT";
	}


$back = $mw -> Toplevel();
my $w = $back->screenwidth;
my $h = $back->screenheight;
$back->overrideredirect (1);
$back->MoveToplevelWindow (0,0);
$back->geometry (join('x',$w,$h));

# $mw->bind('<Key-space>' => \&toplevels2);
# $mw->bind('<Key-e>' => \&toper1); 
$back->title("1");
$back->configure( -background => "Black");
if ($pos == 1){

&tm1;	
}elsif($num == 0){
&toplevels1;
}else{
	&toplevels9;
}
}

sub tm1{
	if (($tm eq "yok")&&($num == 1)){
	&toplevels9;
	$mw ->update;
}elsif (($tm eq "yok")&&($num == 0)){
	&toplevels1;
	$mw ->update;
}
	
# 	print OUT "\n\n********POZISYON 1 ve  $tm KULLANILDI********\n";
# 	print OUT1 "\n\n********POZISYON 1 ve $tm KULLANILDI********\n";
	
	if ($num == 1) {
$mw->bind('<Key-space>' => sub{ $tm1->withdraw();
&toplevels9; });
	$mw ->update;
	}elsif ($num == 0){
$mw->bind('<Key-space>' => sub{ $tm1->withdraw();
&toplevels1; });
	$mw ->update;
	}


	$mw ->update;
$tm1 = $mw -> Toplevel();
my $w = $tm1->screenwidth;
my $h = $tm1->screenheight;
$tm1->overrideredirect (1);
$tm1->MoveToplevelWindow (0,0);
$tm1->geometry (join('x',$w,$h));


# $mw->bind('<Key-e>' => \&toper1); 
# $mw->bind('<Key-u>' => \&toperescape1);
$tm1->title("1");
$tm1->configure( -background => "Black");


# 
# $imagetm1 = $tm1->Photo(-file => "$tm");
# $tm1->Label(-image => $imagetm1,-background => "Black")->pack(-pady => 150);

open INTM, $tm || (die "list.txt");
@tms=<INTM>;
# @tms = decode('utf-8', @tms);

foreach $tmt (@tms){
# 	chomp $tmt;
	$tmts[$tmcount]= decode('utf-8', $tmt);
	$tmcount++;
}

$tm1->Label(-text => "@tmts", -font => ['courier', '14', 'bold'], -background => "Black", -foreground => 'White')->pack(-anchor => 'center', -expand => 1);


$mw->bind('<Key-Escape>' => sub{ exit });	
}
sub errore{


$toperror = $mw -> Toplevel();
my $w = $toperror->screenwidth;
my $h = $toperror->screenheight;
$toperror->overrideredirect (1);
$toperror->MoveToplevelWindow (0,0);
$toperror->geometry (join('x',$w,$h));

# $mw->bind('<Key-space>' => \&toplevels2);
# $mw->bind('<Key-e>' => \&toper1); 
$mw->bind('<Key-u>' => \&toperescapeerror1);
$mw->bind('<Key-space>' => sub{});
$toperror->title("1");
$toperror->configure( -background => "Black");

	$mw ->update;

# $image = $toperror->Photo(-file => "xe.gif");
# $toperror->Label(-image => $image,-background => "Black")->pack(-pady => 150);
# $errorprinte = 'Lutfen devam etmek icin E tusuna basin';

# $errorprinte = decode('utf-8', $errorprinte);
$toperror->Label(-text => "X",-font => ['courier', '100', 'bold'], -background => "Black", -foreground => 'Red')->pack(-pady => 150);
$toperror->Label(-text => "$label_text[5]",-font => ['courier', '30', 'bold'], -background => "Black", -foreground => 'Red')->pack(-anchor => 'center', -expand => 1);
$mw->bind('<Key-Escape>' => sub{ exit });
		    
	     }
	      sub toperescapeerror1{  
		      	$cond2 = $cond2 - 1;
		     destroy $toperror;
		     
		     $back -> raise();
		$top2->withdraw();
		$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if ($ercan >$timepassp){
$ercan = ("ERROR + TIME ERROR");
}else{
	$ercan = ("ERROR");
}
print OUT $file,"\t", $ercan, "\n";
$start = $end;
# $counter++;
if ($counter <=9){
	&toplevels2;
}else {
		$image_number ="";
		
	destroy $top2;
	$presented{$file} == 2;
		if ($num == 1) { 
	&toplevels5;
	}elsif ($num == 0){
	&toplevels3;
	}
}
# 		     &toperescape1;
	     }
	     
	     
sub erroru{
	


$toperror = $mw -> Toplevel();
my $w = $toperror->screenwidth;
my $h = $toperror->screenheight;
$toperror->overrideredirect (1);
$toperror->MoveToplevelWindow (0,0);
$toperror->geometry (join('x',$w,$h));

$mw->bind('<Key-e>' => \&topererror1);
$mw->bind('<Key-space>' => sub{});
$toperror->title("1");
$toperror->configure( -background => "Black");
	$mw ->update;
	$toperror ->update;
# $image = $toperror->Photo(-file => "xi.gif");
# $toperror->Label(-image => $image,-background => "Black")->pack(-pady => 150);
$toperror->Label(-text => "X",-font => ['courier', '100', 'bold'], -background => "Black", -foreground => 'Red')->pack(-pady => 150);
$toperror->Label(-text => "$label_text[6]",-font => ['courier', '30', 'bold'], -background => "Black", -foreground => 'Red')->pack(-anchor => 'center', -expand => 1);

$mw->bind('<Key-Escape>' => sub{ exit });
    
	     }
sub topererror1{
	
	destroy $toperror;
		$cond1 = $cond1 - 1;

	$back -> raise(); 
$top2->withdraw();
$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if ($ercan >$timepassp){

$ercan = ("ERROR + TIME ERROR");
}else{
	$ercan = ("ERROR");
}

print OUT $file,"\t", $ercan, "\n";

$start = $end;
# $counter++;
if ($counter <=9){
	
	&toplevels2;
}else {
	$image_number ="";

	destroy $top2;
	$presented{$file} == 2;
		if ($num == 1) { 
	&toplevels5;
	}elsif ($num == 0){
	&toplevels3;
	}
}

	     }
	     
	     

	
	
	
		     

 sub toper1{
	
$back -> raise(); 
# $top2->withdraw();
$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if ($ercan <$timepassp){
print OUT $file,"\t", "E","\t", $ercan, "\n";
print OUT1 $file,"\t", "E","\t", $ercan, "\n";
$start = $end;
$counter++;
}else{
			if (($image_number > 15)&&($image_number < 24)){
$cond1 = $cond1-1;
}elsif(($image_number > 23)&&($image_number < 32)){
	$cond2 = $cond2-1;

}
print OUT $file,"\t", "TIME_ERROR", "\n";

$start = $end;
}

if ($counter <=9){
	&toplevels2;
}else {
	$image_number ="";

	destroy $top2;
	$presented{$file} == 2;

	if ($num == 1) { 
	&toplevels5;
	}elsif ($num == 0){
	&toplevels3;
	}
}
	}
	sub toperescape1{
		
		$back -> raise();
		$top2->withdraw();
		$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);

if ($ercan <$timepassp){
print OUT $file,"\t", "U","\t", $ercan, "\n";
print OUT1 $file,"\t", "U","\t", $ercan, "\n";
$start = $end;
$counter++;
}else{
			if (($image_number > 15)&&($image_number < 24)){
$cond1 = $cond1-1;
}elsif(($image_number > 23)&&($image_number < 32)){
	$cond2 = $cond2-1;

}
print OUT $file,"\t", "TIME_ERROR", "\n";
$start = $end;
}


if ($counter <=9){
	&toplevels2;
}else {
		$image_number ="";


	destroy $top2;
	$presented{$file} == 2;
	if ($num == 1) { 
	&toplevels5;
	}elsif ($num == 0){
	&toplevels3;
	}
	
}

	} 	     
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # #TALiMAT BiR # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 


sub toplevels1{
	
	
		$cond3 = 0;
	 	$cond4 = 0;
	 	$cond1 = 0;
	 	$cond2 = 0;	
		$counter = 0;	
	if ($num == 1) {
		print OUT "\n********iSiM BLOGU-1********\n";
		print OUT1 "\n********iSiM BLOGU-1********\n"; 
			$mw->bind('<Key-space>' => \&toplevels2); 
	
	}else{
		print OUT "\n********iSiM BLOGU-1********\n";
		print OUT1 "\n********iSiM BLOGU-1********\n";
	}

$mw->bind('<Key-e>' => sub{});
$mw->bind('<Key-u>' => sub{});	
$mw->bind('<Key-space>' => \&toplevels2);
	$mw ->update;
$top = $mw -> Toplevel();
my $w = $top->screenwidth;
my $h = $top->screenheight;
$top->overrideredirect (1);
$top->MoveToplevelWindow (0,0);
$top->geometry (join('x',$w,$h));


# $mw->bind('<Key-e>' => \&toper1); 
# $mw->bind('<Key-u>' => \&toperescape1);
$top->title("1");
$top->configure( -background => "Black");



# $image = $top->Photo(-file => "talimat1.gif");
# $top->Label(-image => $image,-background => "Black")->pack(-pady => 150);
			
$top_tab = $top -> Label(-text=>"$genderselect",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> pack(-anchor => 'ne');


$top_tab = $top -> Label(-text=>"$term_select[0]",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> place(-x=>10,-y=>10);
$top->Label(-text => "@talimat_1", -background => "Black", -foreground => 'White', -font => ['courier', '13', 'bold'])->pack(-pady => 150);		
			
# $top_tab = $top -> Label(-text=>"ARAP",
# 			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> place(-x=>10,-y=>50);
# 			
# $top_tab = $top -> Label(-text=>"$genderselect",
# 			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> pack(-anchor => 'ne');

	
$mw->bind('<Key-Escape>' => sub{ exit });
		
		
$id = $top->after(0, sub{});

    
	     }
# **************************************************


sub toplevels2{
	$id->cancel;
$timer = 0;
	$top->withdraw();
	
$top2 = $mw -> Toplevel();
my $w = $top2->screenwidth;
my $h = $top2->screenheight;
$top2->overrideredirect (1);
$top2->MoveToplevelWindow (0,0);
$top2->geometry (join('x',$w,$h));
# $mw->bind('<Key-space>' => \&toper1);
# $mw->bind('<Key-e>' => \&toper1); 
# $mw->bind('<Key-u>' => \&toperescape1);
# $imagetimer = $top2->Photo(-file => "timee.gif");
$top2->title("1");
$top2->configure( -background => "Black");
$mw->bind('<Key-space>' => sub{});


$top_tab2 = $top2 -> Label(-text=>"$term_select[0]",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> place(-x=>10,-y=>10);
			

			
$top_tab2 = $top2 -> Label(-text=>"$genderselect",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> pack(-anchor => 'ne');	
	
AGAIN:			
			
$image_number = int(rand(32));
if ($image_number <16) {
	$colorselect = 'Green';
}else{
	$colorselect = 'White';
}
if ($image_number <16){


		goto AGAIN;
}



if (($genderselectp == 2)&&(($image_number > 23)&&($image_number < 32))){
$file = "$image_number".'_1'; 
}else{
$file = "$image_number";
}
if (($image_number > 15)&&($image_number < 24)){
$cond1++;
if ($cond1 > 5){
	goto AGAIN;
}
}elsif(($image_number > 23)&&($image_number < 32)){
	$cond2++;
	if ($cond2 > 5){
	goto AGAIN;
}
}

	
$image = $listofnumbers{$file};
$top2->Label(-text => $image, -background => "Black", -foreground => "$colorselect", -font => ['courier', '30', 'bold'])->pack(-anchor => 'center', -expand => 1);

$start = time();
# $imagetimer = $top2->Photo(-file => "timee.gif");


$id = $top2->after($timepass, sub{$timer++; $top2->Label(-text=>$label_text[2], -font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Red')->pack(-pady => 100); });



if (($image_number > 15)&&($image_number < 24)){

$mw->bind('<Key-e>' => \&toper1); 
$mw->bind('<Key-u>' => \&erroru); 
$mw ->update;
}elsif (($image_number > 23)&&($image_number < 32)){

$mw->bind('<Key-e>' => \&errore); 
$mw->bind('<Key-u>' => \&toperescape1);
$mw ->update;
}

#  &timeerror;
			
}	     
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # #TALiMAT iKi # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 


sub errore2{
	$mw ->update;
$toperror2 = $mw -> Toplevel();
my $w = $toperror2->screenwidth;
my $h = $toperror2->screenheight;
$toperror2->overrideredirect (1);
$toperror2->MoveToplevelWindow (0,0);
$toperror2->geometry (join('x',$w,$h));

$mw->bind('<Key-u>' => \&toperescapeerror2);
$mw->bind('<Key-space>' => sub{});
$toperror2->title("1");
$toperror2->configure( -background => "Black");



# $image = $toperror2->Photo(-file => "xe.gif");
# $toperror2->Label(-image => $image,-background => "Black")->pack(-pady => 150);
$toperror2->Label(-text => "X",-font => ['courier', '100', 'bold'], -background => "Black", -foreground => 'Red')->pack(-pady => 150);
$toperror2->Label(-text => "$label_text[5]",-font => ['courier', '30', 'bold'], -background => "Black", -foreground => 'Red')->pack(-anchor => 'center', -expand => 1);

$mw->bind('<Key-Escape>' => sub{ exit });
		    
	     }
	      sub toperescapeerror2{
		      $cond4 = $cond4 - 1;
		      	$mw ->update;
		     destroy $toperror2;
			
		     $back -> raise();
		$top4->withdraw();
		$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if ($ercan >$timepassp){
$ercan = ("ERROR + TIME ERROR");
}else{
	$ercan = ("ERROR");
}
print OUT $file,"\t", $ercan, "\n";
$start = $end;
# $counter++;
if ($counter <=9){
	&toplevels4;
}else {
		$image_number ="";
	destroy $top4;
	$presented{$file} == 1;
	if (($pos == 1)&&($num == 0)){
	&toplevels5;
}elsif(($pos == 2)&&($num == 0)){
	&tm2
}else{
	&toplevels5;
}

}
# 		     &toperescape1;
	     }
	     
	     
sub erroru2{
	$mw ->update;
$toperror2 = $mw -> Toplevel();
my $w = $toperror2->screenwidth;
my $h = $toperror2->screenheight;
$toperror2->overrideredirect (1);
$toperror2->MoveToplevelWindow (0,0);
$toperror2->geometry (join('x',$w,$h));

$mw->bind('<Key-e>' => \&topererror2);
$mw->bind('<Key-space>' => sub{});
$toperror2->title("1");
$toperror2->configure( -background => "Black");

$mw->bind('<Key-space>' => sub{});

# $image = $toperror2->Photo(-file => "xi.gif", );
# $toperror2->Label(-image => $image,-background => "Black")->pack(-pady => 150);
$toperror2->Label(-text => "X",-font => ['courier', '100', 'bold'], -background => "Black", -foreground => 'Red')->pack(-pady => 150);
$toperror2->Label(-text => "$label_text[6]",-font => ['courier', '30', 'bold'], -background => "Black", -foreground => 'Red')->pack(-anchor => 'center', -expand => 1);

$mw->bind('<Key-Escape>' => sub{ exit });
    
	     }
sub topererror2{
destroy $toperror2;
		$cond3 = $cond3 - 1;

		$mw ->update;
	$back -> raise(); 
$top4->withdraw();
$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if ($ercan >$timepassp){
$ercan = ("ERROR + TIME ERROR");
}else{
	$ercan = ("ERROR");
}
print OUT $file,"\t", $ercan, "\n";

$start = $end;
# $counter++;
if ($counter <=9){
	&toplevels4;
}else {
	$image_number ="";
	destroy $top4;
	$presented{$file} == 1;
	
	if (($pos == 1)&&($num == 0)){
	&toplevels5;
}elsif(($pos == 2)&&($num == 0)){
	&tm2
}else{
	&toplevels5;
}
}
	
	
	
	
# 	&toper1;
	     }
	     
	     
	     

 sub toper2{
	 	$mw ->update;
# $back -> raise(); 
# $top4->withdraw();
$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
print OUT $file,"\t", "E","\t", $ercan, "\n";
print OUT1 $file,"\t", "E","\t", $ercan, "\n";

if ($ercan <$timepassp){
print OUT $file,"\t", "E","\t", $ercan, "\n";
print OUT1 $file,"\t", "E","\t", $ercan, "\n";
$start = $end;
$counter++;
}else{
			if ($image_number2 < 8){
$cond3 = $cond3-1;
}elsif(($image_number2 > 7)&&($image_number2 < 16)){
	$cond4 = $cond4-1;

}







print OUT $file,"\t", "TIME_ERROR", "\n";

$start = $end;
}

if ($counter <=9){
	&toplevels4;
}else {
	$image_number ="";
	destroy $top4;
	$presented{$file} == 1;
	
	if (($pos == 1)&&($num == 0)){
	&toplevels5;
}elsif(($pos == 2)&&($num == 0)){
	&tm2
}else{
	&toplevels5;
}
}
	}
	sub toperescape2{
			$mw ->update;
# 		$back -> raise();
# 		$top4->withdraw();
		$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);


if ($ercan <$timepassp){
print OUT $file,"\t", "U","\t", $ercan, "\n";
print OUT1 $file,"\t", "U","\t", $ercan, "\n";
$start = $end;
$counter++;
}else{
if ($image_number2 < 8){
$cond3 = $cond3-1;
}elsif(($image_number2 > 7)&&($image_number2 < 16)){
	$cond4 = $cond4-1;

}
print OUT $file,"\t", "TIME_ERROR", "\n";

$start = $end;
}
if ($counter <=9){
	&toplevels4;
}else {
		$image_number ="";
	destroy $top4;
	$presented{$file} == 1;
	if (($pos == 1)&&($num == 0)){
	&toplevels5;
}elsif(($pos == 2)&&($num == 0)){
	&tm2
}else{
	&toplevels5;
}

	} 
}	     

# 
# 
sub toplevels3{
	
	print OUT "\n********SiFAT BLOGU-1********\n";
	print OUT1 "\n********SiFAT BLOGU-1********\n";
$mw->bind('<Key-e>' => sub{});
$mw->bind('<Key-u>' => sub{});
$mw->bind('<Key-space>' => \&toplevels4);
		$cond3 = 0;
	 	$cond4 = 0;
	 	$cond1 = 0;
	 	$cond2 = 0;	
$counter = 0;
	
		$mw ->update;

$top3 = $mw -> Toplevel();
my $w = $top3->screenwidth;
my $h = $top3->screenheight;
$top3->overrideredirect (1);
$top3->MoveToplevelWindow (0,0);
$top3->geometry (join('x',$w,$h));
# $level ="toplevels4";

# $mw->bind('<Key-e>' => \&toper2); 
#  $mw->bind('<Key-u>' => \&toperescape);
$top3->title("3");
$top3->configure( -background => "Black");







$top_tab3 = $top3 -> Label(-text=>$term_select[3],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> place(-x=>10,-y=>10);
			
			
# $top_tab = $top -> Label(-text=>"ARAP",
# 			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> place(-x=>10,-y=>50);
$righttopkt = $righttopkt - (length $term_select[4]);				
$top_tab3 = $top3 -> Label(-text=>$term_select[4],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> pack(-anchor => 'ne');	
if ($num == 0){
# $image3 = $top3->Photo(-file => "talimat2.gif");
# $top3->Label(-image => $image3,-background => "Black")->pack(-pady => 150);
$top3->Label(-text => "@talimat_2", -background => "Black", -foreground => 'White', -font => ['courier', '13', 'bold'])->pack(-pady => 150);
}elsif($num == 1){
# $image3 = $top3->Photo(-file => "talimat5.gif");
# $top3->Label(-image => $image3,-background => "Black")->pack(-pady => 150);
$top3->Label(-text => "@talimat_5", -background => "Black", -foreground => 'White', -font => ['courier', '13', 'bold'])->pack(-pady => 150);

}	
$mw->bind('<Key-Escape>' => sub{ exit });
		
		
$id = $top3->after(0, sub{});			
}

		
sub toplevels4{
$id->cancel;
	$mw ->update;
$top4 = $mw -> Toplevel();
my $w = $top4->screenwidth;
my $h = $top4->screenheight;
$top4->overrideredirect (1);
$top4->MoveToplevelWindow (0,0);
$top4->geometry (join('x',$w,$h));
# $mw->bind('<Key-space>' => \&toplevels3);
# $mw->bind('<Key-e>' => \&toper2); 
# $mw->bind('<Key-u>' => \&toperescape2);
$top4->title("1");
$top4->configure( -background => "Black");

$mw->bind('<Key-space>' => sub{});

$top_tab4 = $top4 -> Label(-text=>$term_select[3],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> place(-x=>10,-y=>10);
			
$righttopkt = $righttopkt - (length $term_select[4]);
			
$top_tab4 = $top4 -> Label(-text=>$term_select[4],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> pack(-anchor => 'ne');	
	
		
AGAIN2:
$image_number2 = int(rand(16));
if ($image_number2 <16) {
	$colorselect = 'Green';
}else{
	$colorselect = 'White';
}
if (($genderselectp == 2)&&(($image_number2 > 23)&&($image_number2 < 32))){
$file = "$image_number2".'_1'; 
}else{
$file = "$image_number2";
}
# $file = 'e.png';
if ($image_number2 < 8){
$cond3++;
if ($cond3 > 5){
	goto AGAIN2;
}
}elsif(($image_number2 > 7)&&($image_number2 < 16)){
	$cond4++;
	if ($cond4 > 5){
	goto AGAIN2;
}
}


$image = $listofnumbers{$file};
$top4->Label(-text => $image, -background => "Black", -foreground => "$colorselect", -font => ['courier', '30', 'bold'])->pack(-anchor => 'center', -expand => 1);

$start = time();



$id = $top4->after($timepass, sub{$timer++; $top4->Label(-text=>$label_text[2], -font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Red')->pack(-pady => 100); });

# $imagetimer = $top4->Photo(-file => "timee.gif");
# 
# 
# $id = $top4->after($timepass, sub{$timer++; $top4->Label(-image => $imagetimer,-background => "Black")->pack(-pady => 100); });
if (($image_number2 < 8)){

$mw->bind('<Key-e>' => \&toper2); 
$mw->bind('<Key-u>' => \&erroru2); 
}elsif (($image_number2 > 7)&&($image_number2 < 16)){

$mw->bind('<Key-e>' => \&errore2); 
$mw->bind('<Key-u>' => \&toperescape2);
}else{
	goto AGAIN2;


}





  
}

sub tm2{

	if ($tm eq "yok"){
	&toplevels5;
	$mw ->update;
}
# 	print OUT "\n********TM2 is used********\n";
# 	print OUT1 "\n********TM2 is used********\n";
	
$mw->bind('<Key-space>' => \&toplevels5);
	$mw ->update;
$tm1 = $mw -> Toplevel();
my $w = $tm1->screenwidth;
my $h = $tm1->screenheight;
$tm1->overrideredirect (1);
$tm1->MoveToplevelWindow (0,0);
$tm1->geometry (join('x',$w,$h));


# $mw->bind('<Key-e>' => \&toper1); 
# $mw->bind('<Key-u>' => \&toperescape1);
$tm1->title("1");
$tm1->configure( -background => "Black");



$imagetm1 = $tm1->Photo(-file => "$tm");
$tm1->Label(-image => $imagetm1,-background => "Black")->pack(-pady => 150);
	
$mw->bind('<Key-Escape>' => sub{ exit });	
}

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # #TALiMAT 3 # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 


sub errore3{
	$mw ->update;
$toperror3 = $mw -> Toplevel();
my $w = $toperror3->screenwidth;
my $h = $toperror3->screenheight;
$toperror3->overrideredirect (1);
$toperror3->MoveToplevelWindow (0,0);
$toperror3->geometry (join('x',$w,$h));

$mw->bind('<Key-u>' => \&toperescapeerror3);
$mw->bind('<Key-space>' => sub{});
$toperror3->title("1");
$toperror3->configure( -background => "Black");


# 
# $image = $toperror3->Photo(-file => "xe.gif");
# $toperror3->Label(-image => $image,-background => "Black")->pack(-pady => 150);
$toperror3->Label(-text => "X",-font => ['courier', '100', 'bold'], -background => "Black", -foreground => 'Red')->pack(-pady => 150);
$toperror3->Label(-text => "$label_text[5]",-font => ['courier', '30', 'bold'], -background => "Black", -foreground => 'Red')->pack(-anchor => 'center', -expand => 1);

$mw->bind('<Key-Escape>' => sub{ exit });
		    
	     }
	      sub toperescapeerror3{
		    
# 		$cond4 = $cond4 - 1;
# 		$cond2 = $cond2 - 1;
if(($image_number3 > 7)&&($image_number3 < 16)){
	$cond4 = $cond4 - 1;
}		

if(($image_number3 > 23)&&($image_number3 < 32)){
	$cond2 = $cond2 - 1;
}		
      	$mw ->update;
		     destroy $toperror3;
		     
		     $back -> raise();
		$top6->withdraw();
		$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if ($ercan >$timepassp){
$ercan = ("ERROR + TIME ERROR");
}else{
	$ercan = ("ERROR");
}
print OUT $file,"\t", $ercan, "\n";
$start = $end;
# $counter++;
if ($counter <=19){
	&toplevels6;
}else {
		$image_number ="";
	destroy $top6;
	$presented{$file} == 1;
	&toplevels7;
}
# 		     &toperescape1;
	     }
	     
	     
sub erroru3{
	$mw ->update;
$toperror3 = $mw -> Toplevel();
my $w = $toperror3->screenwidth;
my $h = $toperror3->screenheight;
$toperror3->overrideredirect (1);
$toperror3->MoveToplevelWindow (0,0);
$toperror3->geometry (join('x',$w,$h));

$mw->bind('<Key-e>' => \&topererror3);
$mw->bind('<Key-space>' => sub{});
$toperror3->title("1");
$toperror3->configure( -background => "Black");



# $image = $toperror3->Photo(-file => "xi.gif");
# $toperror3->Label(-image => $image,-background => "Black")->pack(-pady => 150);
$toperror3->Label(-text => "X",-font => ['courier', '100', 'bold'], -background => "Black", -foreground => 'Red')->pack(-pady => 150);
$toperror3->Label(-text => "$label_text[6]",-font => ['courier', '30', 'bold'], -background => "Black", -foreground => 'Red')->pack(-anchor => 'center', -expand => 1);

$mw->bind('<Key-Escape>' => sub{ exit });
    
	     }
sub topererror3{
	destroy $toperror3;
#         $cond3 = $cond3 - 1;
# 		$cond1 = $cond1 - 1;
		
		
if($image_number3 < 8){
	$cond3 = $cond3 - 1;
}
if (($image_number3 > 15)&&($image_number3 < 24)){
	$cond1 = $cond1 - 1;
}


		$mw ->update;
# 	$back -> raise(); 
# $top6->withdraw();
$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if ($ercan >$timepassp){
$ercan = ("ERROR + TIME ERROR");
}else{
	$ercan = ("ERROR");
}
print OUT $file,"\t", $ercan, "\n";

$start = $end;
# $counter++;
if ($counter <=19){
	&toplevels6;
}else {
	$image_number ="";
	destroy $top6;
	$presented{$file} == 1;
	
	&toplevels7;
}
	
	
	
	
# 	&toper1;
	     }
	     
	     
	     

 sub toper3{
	 	$mw ->update;
	 	
# 	$back -> raise(); 
# $top6->withdraw();
$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);

if ($ercan <$timepassp){
print OUT $file,"\t", "E","\t", $ercan, "\n";
print OUT1 $file,"\t", "E","\t", $ercan, "\n";
$start = $end;
$counter++;
}else{
			if (($image_number3 > 15)&&($image_number3 < 24)){
$cond1 = $cond1-1;
}elsif(($image_number3 > 23)&&($image_number3 < 32)){
	$cond2 = $cond2-1;

}elsif($image_number3 < 8){
	$cond3 = $cond3-1;

}elsif(($image_number3 > 7)&&($image_number3 < 16)){
	$cond4 = $cond4-1;
}

print OUT $file,"\t", "TIME_ERROR", "\n";

$start = $end;
}
if ($counter <=19){
	&toplevels6;
}else {
	$image_number ="";
	destroy $top6;
	$presented{$file} == 1;
	
	&toplevels7;
}
	}
	sub toperescape3{
			$mw ->update;
# 	$back -> raise(); 
# $top6->withdraw();
		$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);


if ($ercan <$timepassp){
print OUT $file,"\t", "U","\t", $ercan, "\n";
print OUT1 $file,"\t", "U","\t", $ercan, "\n";
$start = $end;
$counter++;
}else{
if (($image_number3 > 15)&&($image_number3 < 24)){
$cond1 = $cond1-1;
}elsif(($image_number3 > 23)&&($image_number3 < 32)){
	$cond2 = $cond2-1;

}elsif($image_number3 < 8){
	$cond3 = $cond3-1;

}elsif(($image_number3 > 7)&&($image_number3 < 16)){
	$cond4 = $cond4-1;
}
print OUT $file,"\t", "TIME_ERROR", "\n";

$start = $end;
}
if ($counter <=19){
	&toplevels6;
}else {
		$image_number ="";
	destroy $top6;
	$presented{$file} == 1;
	&toplevels7;
}

	} 	     

# 
# 
sub toplevels5{
	print OUT "\n********UYUMLU ESLESTiRME-1********\n";
	print OUT1 "\n********UYUMLU ESLESTiRME-1********\n";
$mw->bind('<Key-e>' => sub{});
$mw->bind('<Key-u>' => sub{});	
$mw->bind('<Key-space>' => \&toplevels6);
		$mw ->update;
		$counter = 0;
		$cond3 = 0;
	 	$cond4 = 0;
	 	$cond1 = 0;
	 	$cond2 = 0;
$top5 = $mw -> Toplevel();
my $w = $top5->screenwidth;
my $h = $top5->screenheight;
$top5->overrideredirect (1);
$top5->MoveToplevelWindow (0,0);
$top5->geometry (join('x',$w,$h));
# $level ="toplevels4";

# $mw->bind('<Key-e>' => \&toper2); 
#  $mw->bind('<Key-u>' => \&toperescape);
$top5->title("3");
$top5->configure( -background => "Black");





$top_tab5_1 = $top5 -> Label(-text=>$term_select[3],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> place(-x=>10,-y=>10);
			
			
$top_tab5_2 = $top5 -> Label(-text=>"$term_select[0]",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> place(-x=>10,-y=>50);
$righttopkt = $righttopkt - (length $term_select[4]);			
$top_tab5_3 = $top5 -> Label(-text=>$term_select[4],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> pack(-anchor => 'ne');	
			
$top_tab5_4 = $top5 -> Label(-text=>"$genderselect",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> pack(-anchor => 'ne');	
			
if ($num == 0){
# $image5 = $top5->Photo(-file => "talimat3.gif");
# $top5->Label(-image => $image5,-background => "Black")->pack(-pady => 150);
$top5->Label(-text => "@talimat_3", -background => "Black", -foreground => 'White', -font => ['courier', '13', 'bold'])->pack(-pady => 150);

}elsif($num == 1){
# $image5 = $top5->Photo(-file => "talimat6.gif");
# $top5->Label(-image => $image5,-background => "Black")->pack(-pady => 150);
$top5->Label(-text => "@talimat_6", -background => "Black", -foreground => 'White', -font => ['courier', '13', 'bold'])->pack(-pady => 150);

}			
$mw->bind('<Key-Escape>' => sub{ exit });
		
		
$id = $top5->after(0, sub{});
			
			}

		
sub toplevels6{
$id->cancel;
	$mw ->update;
$top6 = $mw -> Toplevel();
my $w = $top6->screenwidth;
my $h = $top6->screenheight;
$top6->overrideredirect (1);
$top6->MoveToplevelWindow (0,0);
$top6->geometry (join('x',$w,$h));
# $mw->bind('<Key-space>' => \&toplevels3);
# $mw->bind('<Key-e>' => \&toper2); 
# $mw->bind('<Key-u>' => \&toperescape2);
$top6->title("1");
$top6->configure( -background => "Black");

$mw->bind('<Key-space>' => sub{});

$top_tab6_1 = $top6 -> Label(-text=>$term_select[3],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> place(-x=>10,-y=>10);
$top_tab6_2 = $top6 -> Label(-text=>"$term_select[0]",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> place(-x=>10,-y=>50);			
$righttopkt = $righttopkt - (length $term_select[4]);
			
$top_tab6_3 = $top6 -> Label(-text=>$term_select[4],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> pack(-anchor => 'ne');	
			
$top_tab6_4 = $top6 -> Label(-text=>"$genderselect",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> pack(-anchor => 'ne');		
		
AGAIN3:


$image_number3 = int(rand(32));


if (($genderselectp == 2)&&(($image_number3 > 23)&&($image_number3 < 32))){
$file = "$image_number3".'_1'; 
}else{
$file = "$image_number3";
}
# $file = 'e.png';
if (($image_number3 > 15)&&($image_number3 < 24)){
$cond1++;
if ($cond1 > 5){
	goto AGAIN3;
}
}elsif(($image_number3 > 23)&&($image_number3 < 32)){
	$cond2++;
	if ($cond2 > 5){
	goto AGAIN3;
}
}elsif($image_number3 < 8){
	$cond3++;
	if ($cond3 > 5){
	goto AGAIN3;
}
}elsif(($image_number3 > 7)&&($image_number3 < 16)){
	$cond4++;
	if ($cond4 > 5){
	goto AGAIN3;
}
}
	
$image = $listofnumbers{$file};
$top6->Label(-text => $image, -background => "Black", -foreground => "$colorselect", -font => ['courier', '30', 'bold'])->pack(-anchor => 'center', -expand => 1);

$start = time();



$id = $top6->after($timepass, sub{$timer++; $top6->Label(-text=>$label_text[2], -font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Red')->pack(-pady => 100); });

# $imagetimer = $top6->Photo(-file => "timee.gif");
# 
# 
# $id = $top6->after($timepass, sub{$timer++; $top6->Label(-image => $imagetimer,-background => "Black")->pack(-pady => 100); });

if (($image_number3 > 15)&&($image_number3 < 24)){

$mw->bind('<Key-e>' => \&toper3); 
$mw->bind('<Key-u>' => \&erroru3);
$mw ->update; 
}elsif (($image_number3 > 23)&&($image_number3 < 32)){

$mw->bind('<Key-e>' => \&errore3); 
$mw->bind('<Key-u>' => \&toperescape3);
$mw ->update;
}elsif (($image_number3 < 8)){

$mw->bind('<Key-e>' => \&toper3); 
$mw->bind('<Key-u>' => \&erroru3); 
$mw ->update;
}elsif (($image_number3 > 7)&&($image_number3 < 16)){

$mw->bind('<Key-e>' => \&errore3); 
$mw->bind('<Key-u>' => \&toperescape3);
$mw ->update;
}else{
	goto AGAIN3;
}




  
}



# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # #TALiMAT DORT # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 


sub errore4{
	$mw ->update;
$toperror4 = $mw -> Toplevel();
my $w = $toperror4->screenwidth;
my $h = $toperror4->screenheight;
$toperror4->overrideredirect (1);
$toperror4->MoveToplevelWindow (0,0);
$toperror4->geometry (join('x',$w,$h));

$mw->bind('<Key-u>' => \&toperescapeerror4);
$mw->bind('<Key-space>' => sub{});
$toperror4->title("1");
$toperror4->configure( -background => "Black");



# $image = $toperror4->Photo(-file => "xe.gif");
# $toperror4->Label(-image => $image,-background => "Black")->pack(-pady => 150);
$toperror4->Label(-text => "X",-font => ['courier', '100', 'bold'], -background => "Black", -foreground => 'Red')->pack(-pady => 150);
$toperror4->Label(-text => "$label_text[5]",-font => ['courier', '30', 'bold'], -background => "Black", -foreground => 'Red')->pack(-anchor => 'center', -expand => 1);


$mw->bind('<Key-Escape>' => sub{ exit });
		    
	     }
	      sub toperescapeerror4{
# 		$cond4 = $cond4 - 1;
# 		$cond2 = $cond2 - 1;
		
		if(($image_number4 > 7)&&($image_number4 < 16)){
	$cond4 = $cond4 - 1;
}

if(($image_number4 > 23)&&($image_number4 < 32)){
	$cond2 = $cond2 - 1;
}
		    	$mw ->update;
		     destroy $toperror4;
		
		     $back -> raise();
		$top8->withdraw();
		$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if ($ercan >$timepassp){
$ercan = ("ERROR + TIME ERROR");
}else{
	$ercan = ("ERROR");
}
print OUT $file,"\t", $ercan, "\n";
$start = $end;
# $counter++;
if ($counter <=39){
	&toplevels8;
}else {
		$image_number ="";
	destroy $top8;
	$presented{$file} == 1;
		if ($num == 1) { 
	&toplevels15_0;
	}elsif ($num == 0){
	&toplevels9;
	}
}
# 		     &toperescape1;
	     }
	     
	     
sub erroru4{
	$mw ->update;
$toperror4 = $mw -> Toplevel();
my $w = $toperror4->screenwidth;
my $h = $toperror4->screenheight;
$toperror4->overrideredirect (1);
$toperror4->MoveToplevelWindow (0,0);
$toperror4->geometry (join('x',$w,$h));

$mw->bind('<Key-e>' => \&topererror4);
$mw->bind('<Key-space>' => sub{});
$toperror4->title("1");
$toperror4->configure( -background => "Black");



# $image = $toperror4->Photo(-file => "xi.gif");
# $toperror4->Label(-image => $image,-background => "Black")->pack(-pady => 150);
$toperror4->Label(-text => "X",-font => ['courier', '100', 'bold'], -background => "Black", -foreground => 'Red')->pack(-pady => 150);
$toperror4->Label(-text => "$label_text[6]",-font => ['courier', '30', 'bold'], -background => "Black", -foreground => 'Red')->pack(-anchor => 'center', -expand => 1);

$mw->bind('<Key-Escape>' => sub{ exit });
    
	     }
sub topererror4{
	destroy $toperror4;
#         $cond3 = $cond3 - 1;
# 		$cond1 = $cond1 - 1;
		
if (($image_number4 > 15)&&($image_number4 < 24)){
	$cond1 = $cond1 - 1
}

if($image_number4 < 8){
	$cond3 = $cond3 - 1
}
		
		
 		$mw ->update;
# 	$back -> raise(); 
# $top6->withdraw();
$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if ($ercan >$timepassp){
$ercan = ("ERROR + TIME ERROR");
}else{
	$ercan = ("ERROR");
}
print OUT $file,"\t", $ercan, "\n";

$start = $end;
# $counter++;
if ($counter <=39){
	&toplevels8;
}else {
	$image_number ="";
	destroy $top8;
	$presented{$file} == 1;
	
		if ($num == 1) { 
	&toplevels15_0;
	}elsif ($num == 0){
	&toplevels9;
	}
}
	
	
	
	
# 	&toper1;
	     }
	     
	     
	     

 sub toper4{
	 	$mw ->update;
	 	
# 	$back -> raise(); 
# $top6->withdraw();
$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);


if ($ercan <$timepassp){
print OUT $file,"\t", "E","\t", $ercan, "\n";
print OUT1 $file,"\t", "E","\t", $ercan, "\n";
$start = $end;
$counter++;
}else{
if (($image_number4 > 15)&&($image_number4 < 24)){
$cond1 = $cond1-1;
}elsif(($image_number4 > 23)&&($image_number4 < 32)){
	$cond2 = $cond2-1;

}elsif($image_number4 < 8){
	$cond3 = $cond3-1;

}elsif(($image_number4 > 7)&&($image_number4 < 16)){
	$cond4 = $cond4-1;
}
print OUT $file,"\t", "TIME_ERROR", "\n";

$start = $end;
}
if ($counter <=39){
	&toplevels8;
}else {
	$image_number ="";
	destroy $top8;
	$presented{$file} == 1;
	
		if ($num == 1) { 
	&toplevels15_0;
	}elsif ($num == 0){
	&toplevels9;
	}
}
	}
	sub toperescape4{
			$mw ->update;
# 	$back -> raise(); 
# $top6->withdraw();
		$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);

if ($ercan <$timepassp){
print OUT $file,"\t", "U","\t", $ercan, "\n";
print OUT1 $file,"\t", "U","\t", $ercan, "\n";
$start = $end;
$counter++;
}else{
if (($image_number4 > 15)&&($image_number4 < 24)){
$cond1 = $cond1-1;
}elsif(($image_number4 > 23)&&($image_number4 < 32)){
	$cond2 = $cond2-1;

}elsif($image_number4 < 8){
	$cond3 = $cond3-1;

}elsif(($image_number4 > 7)&&($image_number4 < 16)){
	$cond4 = $cond4-1;
}
print OUT $file,"\t", "TIME_ERROR", "\n";

$start = $end;
}
if ($counter <=39){
	&toplevels8;
}else {
		$image_number ="";
	destroy $top8;
	$presented{$file} == 1;
	&toplevels9;
	
		if ($num == 1) { 
	&toplevels15_0;
	}elsif ($num == 0){
	&toplevels9;
	}
}

	} 	     

# 
# 
sub toplevels7{
	print OUT "\n********UYUMLU ESLESTiRME-2********\n";
	print OUT1 "\n********UYUMLU ESLESTiRME-2********\n";
$mw->bind('<Key-e>' => sub{});
$mw->bind('<Key-u>' => sub{});
$mw->bind('<Key-space>' => \&toplevels8);
		$mw ->update;
		$counter = 0;
		$cond3 = 0;
	 	$cond4 = 0;
	 	$cond1 = 0;
	 	$cond2 = 0;
$top7 = $mw -> Toplevel();
my $w = $top7->screenwidth;
my $h = $top7->screenheight;
$top7->overrideredirect (1);
$top7->MoveToplevelWindow (0,0);
$top7->geometry (join('x',$w,$h));
# $level ="toplevels4";

# $mw->bind('<Key-e>' => \&toper2); 
#  $mw->bind('<Key-u>' => \&toperescape);
$top7->title("3");
$top7->configure( -background => "Black");




$top_tab7_1 = $top7 -> Label(-text=>$term_select[3],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> place(-x=>10,-y=>10);
			
			
$top_tab7_2 = $top7 -> Label(-text=>"$term_select[0]",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> place(-x=>10,-y=>50);
$righttopkt = $righttopkt - (length $term_select[4]);	
$top_tab7_3 = $top7 -> Label(-text=>$term_select[4],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> pack(-anchor => 'ne');	
			
$top_tab7_4 = $top7 -> Label(-text=>"$genderselect",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> pack(-anchor => 'ne');	
			
if ($num == 0){
# $image7 = $top7->Photo(-file => "talimat4.gif");
# $top7->Label(-image => $image7,-background => "Black")->pack(-pady => 150);
$top7->Label(-text => "@talimat_4", -background => "Black", -foreground => 'White', -font => ['courier', '13', 'bold'])->pack(-pady => 150);

}elsif($num == 1){
# $image7 = $top7->Photo(-file => "talimat7.gif");
# $top7->Label(-image => $image7,-background => "Black")->pack(-pady => 150);
$top7->Label(-text => "@talimat_7", -background => "Black", -foreground => 'White', -font => ['courier', '13', 'bold'])->pack(-pady => 150);

}			
$mw->bind('<Key-Escape>' => sub{ exit });
		
		
$id = $top7->after(0, sub{});
			
}

		
sub toplevels8{
$id->cancel;
	$mw ->update;
$top8 = $mw -> Toplevel();
my $w = $top8->screenwidth;
my $h = $top8->screenheight;
$top8->overrideredirect (1);
$top8->MoveToplevelWindow (0,0);
$top8->geometry (join('x',$w,$h));
# $mw->bind('<Key-space>' => \&toplevels3);
# $mw->bind('<Key-e>' => \&toper2); 
# $mw->bind('<Key-u>' => \&toperescape2);
$top8->title("1");
$top8->configure( -background => "Black");

$mw->bind('<Key-space>' => sub{});

$top_tab8_1 = $top8 -> Label(-text=>$term_select[3],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> place(-x=>10,-y=>10);
$top_tab8_2 = $top8 -> Label(-text=>"$term_select[0]",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> place(-x=>10,-y=>50);			

$righttopkt = $righttopkt - (length $term_select[4]);			
$top_tab8_3 = $top8 -> Label(-text=>$term_select[4],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> pack(-anchor => 'ne');	
			
$top_tab8_4 = $top8 -> Label(-text=>"$genderselect",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> pack(-anchor => 'ne');		
		
AGAIN4:


$image_number4 = int(rand(32));

if (($genderselectp == 2)&&(($image_number4 > 23)&&($image_number4 < 32))){
$file = "$image_number4".'_1'; 
}else{
$file = "$image_number4";
}
# $file = 'e.png';
if (($image_number4 > 15)&&($image_number4 < 24)){
$cond1++;
if ($cond1 > 10){
	goto AGAIN4;
}
}elsif(($image_number4 > 23)&&($image_number4 < 32)){
	$cond2++;
	if ($cond2 > 10){
	goto AGAIN4;
}
}elsif($image_number4 < 8){
	$cond3++;
	if ($cond3 > 10){
	goto AGAIN4;
}
}elsif(($image_number4 > 7)&&($image_number4 < 16)){
	$cond4++;
	if ($cond4 > 10){
	goto AGAIN4;
}
}

$image = $listofnumbers{$file};
$top8->Label(-text => $image, -background => "Black", -foreground => "$colorselect", -font => ['courier', '30', 'bold'])->pack(-anchor => 'center', -expand => 1);


$start = time();
$id = $top2->after($timepass, sub{$timer++; $top2->Label(-text=>$label_text[2], -font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Red')->pack(-pady => 100); });

# $imagetimer = $top8->Photo(-file => "timee.gif");
# 
# 
# $id = $top8->after($timepass, sub{$timer++; $top8->Label(-image => $imagetimer,-background => "Black")->pack(-pady => 100); });

if (($image_number4 > 15)&&($image_number4 < 24)){

$mw->bind('<Key-e>' => \&toper4); 
$mw->bind('<Key-u>' => \&erroru4); 
$mw ->update;
}elsif (($image_number4 > 23)&&($image_number4 < 32)){

$mw->bind('<Key-e>' => \&errore4); 
$mw->bind('<Key-u>' => \&toperescape4);
$mw ->update;
}elsif (($image_number4 < 8)){

$mw->bind('<Key-e>' => \&toper4); 
$mw->bind('<Key-u>' => \&erroru4);
$mw ->update; 
}elsif (($image_number4 > 7)&&($image_number4 < 16)){

$mw->bind('<Key-e>' => \&errore4); 
$mw->bind('<Key-u>' => \&toperescape4);
$mw ->update;
}else{
	goto AGAIN4;
}




  
}


# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # #TALiMAT BES # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 


sub errore5{
	$mw ->update;
$toperror5 = $mw -> Toplevel();
my $w = $toperror5->screenwidth;
my $h = $toperror5->screenheight;
$toperror5->overrideredirect (1);
$toperror5->MoveToplevelWindow (0,0);
$toperror5->geometry (join('x',$w,$h));

$mw->bind('<Key-u>' => \&toperescapeerror5);
$mw->bind('<Key-space>' => sub{});
$toperror5->title("1");
$toperror5->configure( -background => "Black");


# 
# $image = $toperror5->Photo(-file => "xe.gif");
# $toperror5->Label(-image => $image,-background => "Black")->pack(-pady => 150);
$toperror5->Label(-text => "X",-font => ['courier', '100', 'bold'], -background => "Black", -foreground => 'Red')->pack(-pady => 150);
$toperror5->Label(-text => "$label_text[5]",-font => ['courier', '30', 'bold'], -background => "Black", -foreground => 'Red')->pack(-anchor => 'center', -expand => 1);
$mw->bind('<Key-Escape>' => sub{ exit });
		    
	     }
	      sub toperescapeerror5{
			$cond1 = $cond1 - 1;
			
		      	$mw ->update;
		     destroy $toperror5;
		
        $back -> raise();
		$top10->withdraw();
		$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if ($ercan >$timepassp){
$ercan = ("ERROR + TIME ERROR");
}else{
	$ercan = ("ERROR");
}
print OUT $file,"\t", $ercan, "\n";
$start = $end;
# $counter++;
if ($counter <=9){
	&toplevels10;
}else {
		$image_number ="";
	destroy $top10;
	$presented{$file} == 1;
			if (($pos == 1)&&($num == 1)){
	 &toplevels3_1;
}elsif(($pos == 2)&&($num == 1)){
	 &toplevels3_1;
}else{
	&toplevels11;
}
}
# 		     &toperescape1;
	     }
	     
	     
sub erroru5{
	$mw ->update;
$toperror5 = $mw -> Toplevel();
my $w = $toperror5->screenwidth;
my $h = $toperror5->screenheight;
$toperror5->overrideredirect (1);
$toperror5->MoveToplevelWindow (0,0);
$toperror5->geometry (join('x',$w,$h));

$mw->bind('<Key-e>' => \&topererror5);
$mw->bind('<Key-space>' => sub{});
$toperror5->title("1");
$toperror5->configure( -background => "Black");



# $image = $toperror5->Photo(-file => "xi.gif");
# $toperror5->Label(-image => $image,-background => "Black")->pack(-pady => 150);

$toperror5->Label(-text => "X",-font => ['courier', '100', 'bold'], -background => "Black", -foreground => 'Red')->pack(-pady => 150);
$toperror5->Label(-text => "$label_text[6]",-font => ['courier', '30', 'bold'], -background => "Black", -foreground => 'Red')->pack(-anchor => 'center', -expand => 1);

$mw->bind('<Key-Escape>' => sub{ exit });
    
	     }
sub topererror5{
	destroy $toperror5; 
		$cond2 = $cond2 - 1;
		$mw ->update;
# 	$back -> raise(); 
# $top6->withdraw();
$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if ($ercan >$timepassp){
$ercan = ("ERROR + TIME ERROR");
}else{
	$ercan = ("ERROR");
}
print OUT $file,"\t", $ercan, "\n";

$start = $end;
# $counter++;
if ($counter <=9){
	&toplevels10;
}else {
	$image_number ="";
	destroy $top10;
	$presented{$file} == 1;
	
			if (($pos == 1)&&($num == 1)){
	 &toplevels3_1;
}elsif(($pos == 2)&&($num == 1)){
	 &toplevels3_1;
}else{
	&toplevels11;
}
}
	
	
	
	
# 	&toper1;
	     }
	     
	     
	     

 sub toper5{
	 	$mw ->update;
	 	
# 	$back -> raise(); 
# $top6->withdraw();
$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);


if ($ercan <$timepassp){
print OUT $file,"\t", "E","\t", $ercan, "\n";
print OUT1 $file,"\t", "E","\t", $ercan, "\n";
$start = $end;
$counter++;
}else{
			if (($image_number5 > 15)&&($image_number5 < 24)){
$cond1 = $cond1-1;
}elsif(($image_number5 > 23)&&($image_number5 < 32)){
	$cond2 = $cond2-1;

}
print OUT $file,"\t", "TIME_ERROR", "\n";

$start = $end;
}
if ($counter <=9){
	&toplevels10;
}else {
	$image_number ="";
	destroy $top10;
	$presented{$file} == 1;
	
			if (($pos == 1)&&($num == 1)){
	&toplevels3_1;
}elsif(($pos == 2)&&($num == 1)){
	&toplevels3_1;
}else{
	&toplevels11;
}
}
	}
	sub toperescape5{
			$mw ->update;
# 	$back -> raise(); 
# $top6->withdraw();
		$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);

$start = $end;
if ($ercan <$timepassp){
print OUT $file,"\t", "U","\t", $ercan, "\n";
print OUT1 $file,"\t", "U","\t", $ercan, "\n";
$start = $end;
$counter++;
}else{
			if (($image_number5 > 15)&&($image_number5 < 24)){
$cond1 = $cond1-1;
}elsif(($image_number5 > 23)&&($image_number5 < 32)){
	$cond2 = $cond2-1;

}
print OUT $file,"\t", "TIME_ERROR", "\n";

$start = $end;
}
if ($counter <=9){
	&toplevels10;
}else {
		$image_number ="";
	destroy $top10;
	$presented{$file} == 1;
			if (($pos == 1)&&($num == 1)){
	&toplevels3_1;
}elsif(($pos == 2)&&($num == 1)){
&toplevels3_1;
}else{
	&toplevels11;
}
	
	
}

	} 	     

# 
# 




sub toplevels9{
	print OUT "\n********iSiM BLOGU-2********\n";
	print OUT1 "\n********iSiM BLOGU-2********\n";
$mw->bind('<Key-e>' => sub{});
$mw->bind('<Key-u>' => sub{});
$mw->bind('<Key-space>' => \&toplevels10);
		$mw ->update;
		$counter = 0;
		$cond3 = 0;
	 	$cond4 = 0;
	 	$cond1 = 0;
	 	$cond2 = 0;
$top9 = $mw -> Toplevel();
my $w = $top9->screenwidth;
my $h = $top9->screenheight;
$top9->overrideredirect (1);
$top9->MoveToplevelWindow (0,0);
$top9->geometry (join('x',$w,$h));
# $level ="toplevels4";

# $mw->bind('<Key-e>' => \&toper2); 
#  $mw->bind('<Key-u>' => \&toperescape);
$top9->title("3");
$top9->configure( -background => "Black");




$top_tab9_1 = $top9 -> Label(-text=>"$genderselect",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> place(-x=>10,-y=>10);
			
$righttopdb = $righttopdb - (length $term_select[0]);			
$top_tab9_3 = $top9 -> Label(-text=>"$term_select[0]",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> pack(-anchor => 'ne');	
if ($num == 0){
# $image9 = $top9->Photo(-file => "talimat5.gif");
# $top9->Label(-image => $image9,-background => "Black")->pack(-pady => 150);
$top9->Label(-text => "@talimat_5", -background => "Black", -foreground => 'White', -font => ['courier', '13', 'bold'])->pack(-pady => 150);

}elsif($num == 1){
# $image9 = $top9->Photo(-file => "talimat1.gif");
# $top9->Label(-image => $image9,-background => "Black")->pack(-pady => 150);
$top9->Label(-text => "@talimat_1", -background => "Black", -foreground => 'White', -font => ['courier', '13', 'bold'])->pack(-pady => 150);

}

$mw->bind('<Key-Escape>' => sub{ exit });
				
$id = $top9->after(0, sub{});			
}

		
sub toplevels10{
$id->cancel;
	$mw ->update;
$top10 = $mw -> Toplevel();
my $w = $top10->screenwidth;
my $h = $top10->screenheight;
$top10->overrideredirect (1);
$top10->MoveToplevelWindow (0,0);
$top10->geometry (join('x',$w,$h));
# $mw->bind('<Key-space>' => \&toplevels3);
# $mw->bind('<Key-e>' => \&toper2); 
# $mw->bind('<Key-u>' => \&toperescape2);
$top10->title("1");
$top10->configure( -background => "Black");

$mw->bind('<Key-space>' => sub{});

$top_tab10_1 = $top10 -> Label(-text=>"$genderselect",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> place(-x=>10,-y=>10);
		

$righttopdb = $righttopdb - (length $term_select[0]);				
$top_tab10_3 = $top10 -> Label(-text=>"$term_select[0]",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> pack(-anchor => 'ne');	
			
	
		
AGAIN5:


$image_number5 = int(rand(32));

if ($image_number5 < 16){
	goto AGAIN5;
}

if (($genderselectp == 2)&&(($image_number5 > 23)&&($image_number5 < 32))){
$file = "$image_number5".'_1'; 
}else{
$file = "$image_number5";
}
# $file = 'e.png';
if (($image_number5 > 15)&&($image_number5 < 24)){
$cond1++;
if ($cond1 > 5){
	goto AGAIN5;
}
}elsif(($image_number5 > 23)&&($image_number5 < 32)){
	$cond2++;
	if ($cond2 > 5){
	goto AGAIN5;
}
}
$image = $listofnumbers{$file};
$top10->Label(-text => $image, -background => "Black", -foreground => 'White', -font => ['courier', '30', 'bold'])->pack(-anchor => 'center', -expand => 1);


$start = time();
$id = $top10->after($timepass, sub{$timer++; $top10->Label(-text=>$label_text[2], -font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Red')->pack(-pady => 100); });

# $imagetimer = $top10->Photo(-file => "timee.gif");
# 
# 
# $id = $top10->after($timepass, sub{$timer++; $top10->Label(-image => $imagetimer,-background => "Black")->pack(-pady => 100); });

if (($image_number5 > 15)&&($image_number5 < 24)){
$mw->bind('<Key-e>' => \&errore5); 
$mw->bind('<Key-u>' => \&toperescape5);

$mw ->update;
}elsif (($image_number5 > 23)&&($image_number5 < 32)){
$mw->bind('<Key-e>' => \&toper5); 
$mw->bind('<Key-u>' => \&erroru5); 

$mw ->update;
}else{
	goto AGAIN5;
}



		

  
} 

# # 
# # 
# # 
# # 
# # 
# # 
sub errore2_1{
	$mw ->update;
$toperror2_1 = $mw -> Toplevel();
my $w = $toperror2_1->screenwidth;
my $h = $toperror2_1->screenheight;
$toperror2_1->overrideredirect (1);
$toperror2_1->MoveToplevelWindow (0,0);
$toperror2_1->geometry (join('x',$w,$h));

$mw->bind('<Key-u>' => \&toperescapeerror2_1);
$mw->bind('<Key-space>' => sub{});
$toperror2_1->title("1");
$toperror2_1->configure( -background => "Black");


# 
# $image = $toperror2_1->Photo(-file => "xe.gif");
# $toperror2_1->Label(-image => $image,-background => "Black")->pack(-pady => 150);
$toperror2_1->Label(-text => "X",-font => ['courier', '100', 'bold'], -background => "Black", -foreground => 'Red')->pack(-pady => 150);
$toperror2_1->Label(-text => "$label_text[5]",-font => ['courier', '30', 'bold'], -background => "Black", -foreground => 'Red')->pack(-anchor => 'center', -expand => 1);
$mw->bind('<Key-Escape>' => sub{ exit });
		    
	     }
	      sub toperescapeerror2_1{
		      $cond4 = $cond4 - 1;
		      	$mw ->update;
		     destroy $toperror2_1;
			
		     $back -> raise();
# 		$top4_1->withdraw();
		$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if ($ercan >$timepassp){
$ercan = ("ERROR + TIME ERROR");
}else{
	$ercan = ("ERROR");
}
print OUT $file,"\t", $ercan, "\n";
$start = $end;
# $counter++;
if ($counter <=9){
	&toplevels4_1;
}else {
		$image_number ="";
# 	destroy $top4_1;
	$presented{$file} == 1;
	if (($pos == 1)&&($num == 1)){
	&toplevels11;
}elsif(($pos == 2)&&($num == 1)){
	&tm3
}else{
	&toplevels11;
}

}
# 		     &toperescape1;
	     }
	     
	     
sub erroru2_1{
	$mw ->update;
$toperror2_1 = $mw -> Toplevel();
my $w = $toperror2_1->screenwidth;
my $h = $toperror2_1->screenheight;
$toperror2_1->overrideredirect (1);
$toperror2_1->MoveToplevelWindow (0,0);
$toperror2_1->geometry (join('x',$w,$h));

$mw->bind('<Key-e>' => \&topererror2_1);
$mw->bind('<Key-space>' => sub{});
$toperror2_1->title("1");
$toperror2_1->configure( -background => "Black");

$mw->bind('<Key-space>' => sub{});

# $image = $toperror2_1->Photo(-file => "xi.gif", );
# $toperror2_1->Label(-image => $image,-background => "Black")->pack(-pady => 150);
$toperror2_1->Label(-text => "X",-font => ['courier', '100', 'bold'], -background => "Black", -foreground => 'Red')->pack(-pady => 150);
$toperror2_1->Label(-text => "$label_text[6]",-font => ['courier', '30', 'bold'], -background => "Black", -foreground => 'Red')->pack(-anchor => 'center', -expand => 1);

$mw->bind('<Key-Escape>' => sub{ exit });
    
	     }
sub topererror2_1{
destroy $toperror2_1;
		$cond3 = $cond3 - 1;

		$mw ->update;
	$back -> raise(); 
$top4_1->withdraw();
$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if ($ercan >$timepassp){
$ercan = ("ERROR + TIME ERROR");
}else{
	$ercan = ("ERROR");
}
print OUT $file,"\t", $ercan, "\n";

$start = $end;
# $counter++;
if ($counter <=9){
	&toplevels4_1;
}else {
	$image_number ="";
	destroy $top4_1;
	$presented{$file} == 1;
	
	if (($pos == 1)&&($num == 1)){
	&toplevels11;
}elsif(($pos == 2)&&($num == 1)){
	&tm3
}else{
	&toplevels11;
}
}
	
	
	
	
# 	&toper1;
	     }
	     
	     
	     

 sub toper2_1{
	 	$mw ->update;
# $back -> raise(); 
# $top4->withdraw();
$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);

if ($ercan <$timepassp){
print OUT $file,"\t", "E","\t", $ercan, "\n";
print OUT1 $file,"\t", "E","\t", $ercan, "\n";
$start = $end;
$counter++;
}else{
if ($image_number2_1 < 8){
	$cond3 = $cond3-1;

}elsif(($image_number2_1 > 7)&&($image_number2_1 < 16)){
	$cond4 = $cond4-1;
}
print OUT $file,"\t", "TIME_ERROR", "\n";

$start = $end;
}
if ($counter <=9){
	&toplevels4_1;
}else {
	$image_number ="";
	destroy $top4_1;
	$presented{$file} == 1;
	
	if (($pos == 1)&&($num == 1)){
	&toplevels11;
}elsif(($pos == 2)&&($num == 1)){
	&tm3
}else{
	&toplevels11;
}
}
	}
	sub toperescape2_1{
			$mw ->update;
# 		$back -> raise();
# 		$top4->withdraw();
		$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);

if ($ercan <$timepassp){
print OUT $file,"\t", "U","\t", $ercan, "\n";
print OUT1 $file,"\t", "U","\t", $ercan, "\n";
$start = $end;
$counter++;
}else{
if ($image_number2_1 < 8){
	$cond3 = $cond3-1;

}elsif(($image_number2_1 > 7)&&($image_number2_1 < 16)){
	$cond4 = $cond4-1;
}
print OUT $file,"\t", "TIME_ERROR", "\n";

$start = $end;
}
if ($counter <=9){
	&toplevels4_1;
}else {
		$image_number ="";
	destroy $top4_1;
	$presented{$file} == 1;
	if (($pos == 1)&&($num == 1)){
	&toplevels11;
}elsif(($pos == 2)&&($num == 1)){
	&tm3
}else{
	&toplevels11;
}

	} 
}	     

# 
# 
sub toplevels3_1{
	print OUT "\n********SiFAT BLOGU-1********\n";
	print OUT1 "\n********SiFAT BLOGU-1********\n";
$mw->bind('<Key-e>' => sub{});
$mw->bind('<Key-u>' => sub{});
$mw->bind('<Key-space>' => \&toplevels4_1);
		$cond3 = 0;
	 	$cond4 = 0;
	 	$cond1 = 0;
	 	$cond2 = 0;	
$counter = 0;
	
		$mw ->update;

$top3_1 = $mw -> Toplevel();
my $w = $top3_1->screenwidth;
my $h = $top3_1->screenheight;
$top3_1->overrideredirect (1);
$top3_1->MoveToplevelWindow (0,0);
$top3_1->geometry (join('x',$w,$h));
# $level ="toplevels4";

# $mw->bind('<Key-e>' => \&toper2); 
#  $mw->bind('<Key-u>' => \&toperescape);
$top3_1->title("3");
$top3_1->configure( -background => "Black");







$top_tab3_1 = $top3_1 -> Label(-text=>$term_select[3],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> place(-x=>10,-y=>10);
			
			
# $top_tab = $top -> Label(-text=>"ARAP",
# 			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> place(-x=>10,-y=>50);
$righttopkt = $righttopkt - (length $term_select[4]);			
$top_tab3_1 = $top3_1 -> Label(-text=>$term_select[4],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> pack(-anchor => 'ne');	
if ($num == 0){
# $image3_1 = $top3_1->Photo(-file => "talimat2.gif");
# $top3->Label(-image => $image3_1,-background => "Black")->pack(-pady => 150);
$top3->Label(-text => "@talimat_2", -background => "Black", -foreground => 'White', -font => ['courier', '13', 'bold'])->pack(-pady => 150);

}elsif($num == 1){
# $image3_1 = $top3_1->Photo(-file => "talimat2.gif");
# $top3_1->Label(-image => $image3_1,-background => "Black")->pack(-pady => 150);
$top3_1->Label(-text => "@talimat_2", -background => "Black", -foreground => 'White', -font => ['courier', '13', 'bold'])->pack(-pady => 150);

}
$mw->bind('<Key-Escape>' => sub{ exit });
		
		
$id = $top3_1->after(0, sub{});	
}

		
sub toplevels4_1{
$id->cancel;
	$mw ->update;
$top4_1 = $mw -> Toplevel();
my $w = $top4_1->screenwidth;
my $h = $top4_1->screenheight;
$top4_1->overrideredirect (1);
$top4_1->MoveToplevelWindow (0,0);
$top4_1->geometry (join('x',$w,$h));
# $mw->bind('<Key-space>' => \&toplevels3);
# $mw->bind('<Key-e>' => \&toper2); 
# $mw->bind('<Key-u>' => \&toperescape2);
$top4_1->title("1");
$top4_1->configure( -background => "Black");



$top_tab4_1 = $top4_1 -> Label(-text=>$term_select[3],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> place(-x=>10,-y=>10);
			
$righttopkt = $righttopkt - (length $term_select[4]);
			
$top_tab4_1 = $top4_1 -> Label(-text=>$term_select[4],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> pack(-anchor => 'ne');	
	
		
AGAIN2_1:
$image_number2_1 = int(rand(16));
if ($image_number2_1 <16) {
	$colorselect = 'Green';
}else{
	$colorselect = 'White';
}
if (($genderselectp == 2)&&(($image_number2_1 > 23)&&($image_number2_1 < 32))){
$file = "$image_number2_1".'_1'; 
}else{
$file = "$image_number2_1";

}
# $file = 'e.png';
if ($image_number2_1 < 8){
$cond3++;

if ($cond3 > 5){
	goto AGAIN2_1;
}
}elsif(($image_number2_1 > 7)&&($image_number2_1 < 16)){
	$cond4++;
	if ($cond4 > 5){
	goto AGAIN2_1;
}
}
$image = $listofnumbers{$file};


$top4_1->Label(-text => $image, -background => "Black", -foreground => "$colorselect", -font => ['courier', '30', 'bold'])->pack(-anchor => 'center', -expand => 1);

$start = time();

$id = $top4_1->after($timepass, sub{$timer++; $top4_1->Label(-text=>$label_text[2], -font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Red')->pack(-pady => 100); });

# $imagetimer = $top4_1->Photo(-file => "timee.gif");
# 
# 
# $id = $top4_1->after($timepass, sub{$timer++; $top4_1->Label(-image => $imagetimer,-background => "Black")->pack(-pady => 100); });

if (($image_number2_1 < 8)){

$mw->bind('<Key-e>' => \&toper2_1); 
$mw->bind('<Key-u>' => \&erroru2_1); 
}elsif (($image_number2_1 > 7)&&($image_number2_1 < 16)){

$mw->bind('<Key-e>' => \&errore2_1); 
$mw->bind('<Key-u>' => \&toperescape2_1);
}else{
	goto AGAIN2_1;


}





  
}



# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # #TALiMAT ALTI # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

sub tm3{
		if ($tm eq "yok"){
	&toplevels11;
	$mw ->update;
}

	print OUT "\n********TM2 is used********\n";
	print OUT1 "\n********TM2 is used********\n";
$mw->bind('<Key-space>' => \&toplevels11);
	$mw ->update;
$tm1 = $mw -> Toplevel();
my $w = $tm1->screenwidth;
my $h = $tm1->screenheight;
$tm1->overrideredirect (1);
$tm1->MoveToplevelWindow (0,0);
$tm1->geometry (join('x',$w,$h));


# $mw->bind('<Key-e>' => \&toper1); 
# $mw->bind('<Key-u>' => \&toperescape1);
$tm1->title("1");
$tm1->configure( -background => "Black");



$imagetm1 = $tm1->Photo(-file => "$tm");
$tm1->Label(-image => $imagetm1,-background => "Black")->pack(-pady => 150);
	
$mw->bind('<Key-Escape>' => sub{ exit });	
}

sub errore6{
	$mw ->update;
$toperror6 = $mw -> Toplevel();
my $w = $toperror6->screenwidth;
my $h = $toperror6->screenheight;
$toperror6->overrideredirect (1);
$toperror6->MoveToplevelWindow (0,0);
$toperror6->geometry (join('x',$w,$h));

$mw->bind('<Key-u>' => \&toperescapeerror6);
$mw->bind('<Key-space>' => sub{});
$toperror6->title("1");
$toperror6->configure( -background => "Black");


# 
# $image = $toperror6->Photo(-file => "xe.gif");
# $toperror6->Label(-image => $image,-background => "Black")->pack(-pady => 150);
$toperror6->Label(-text => "X",-font => ['courier', '100', 'bold'], -background => "Black", -foreground => 'Red')->pack(-pady => 150);
$toperror6->Label(-text => "$label_text[5]",-font => ['courier', '30', 'bold'], -background => "Black", -foreground => 'Red')->pack(-anchor => 'center', -expand => 1);
$mw->bind('<Key-Escape>' => sub{ exit });
		    
	     }
	      sub toperescapeerror6{

# 		$cond4 = $cond4 - 1;
# 		$cond1 = $cond1 - 1;
		
if(($image_number6 > 7)&&($image_number6 < 16)){
	$cond4 = $cond4 - 1;
}
if (($image_number6 > 15)&&($image_number6 < 24)){
	$cond1 = $cond1 - 1;
}


		      	$mw ->update;
		     destroy $toperror6;
		     
		     $back -> raise();
		$top12->withdraw();
		$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if ($ercan >$timepassp){
$ercan = ("ERROR + TIME ERROR");
}else{
	$ercan = ("ERROR");
}
print OUT $file,"\t", $ercan, "\n";
$start = $end;
# $counter++;
if ($counter <=19){
	&toplevels12;
}else {
		$image_number ="";
	destroy $top12;
	$presented{$file} == 1;
	&toplevels13;
}
# 		     &toperescape1;
	     }
	     
	     
sub erroru6{
	$mw ->update;
$toperror6 = $mw -> Toplevel();
my $w = $toperror6->screenwidth;
my $h = $toperror6->screenheight;
$toperror6->overrideredirect (1);
$toperror6->MoveToplevelWindow (0,0);
$toperror6->geometry (join('x',$w,$h));
$mw->bind('<Key-space>' => sub{});
$mw->bind('<Key-e>' => \&topererror6);

$toperror6->title("1");
$toperror6->configure( -background => "Black");



# $image = $toperror6->Photo(-file => "xi.gif");
# $toperror6->Label(-image => $image,-background => "Black")->pack(-pady => 150);
$toperror6->Label(-text => "X",-font => ['courier', '100', 'bold'], -background => "Black", -foreground => 'Red')->pack(-pady => 150);
$toperror6->Label(-text => "$label_text[6]",-font => ['courier', '30', 'bold'], -background => "Black", -foreground => 'Red')->pack(-anchor => 'center', -expand => 1);

$mw->bind('<Key-Escape>' => sub{ exit });
    
	     }
sub topererror6{
	destroy $toperror6; 
#         $cond3 = $cond3 - 1;
# 		$cond2 = $cond2 - 1;
		


if($image_number6 < 8){
	$cond3 = $cond3 - 1;
}
if(($image_number6 > 23)&&($image_number6 < 32)){
	$cond2 = $cond2 - 1;
}
		$mw ->update;
# 	$back -> raise(); 
# $top6->withdraw();
$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if ($ercan >$timepassp){
$ercan = ("ERROR + TIME ERROR");
}else{
	$ercan = ("ERROR");
}
print OUT $file,"\t", $ercan, "\n";

$start = $end;
# $counter++;
if ($counter <=19){
	&toplevels12;
}else {
	$image_number ="";
	destroy $top12;
	$presented{$file} == 1;
	
	&toplevels13;
}
	
	
	
	
# 	&toper1;
	     }
	     
	     
	     

 sub toper6{
	 	$mw ->update;
	 	
# 	$back -> raise(); 
# $top6->withdraw();
$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);


if ($ercan <$timepassp){
print OUT $file,"\t", "E","\t", $ercan, "\n";
print OUT1 $file,"\t", "E","\t", $ercan, "\n";
$start = $end;
$counter++;
}else{
if (($image_number6 > 15)&&($image_number6 < 24)){
$cond1 = $cond1-1;
}elsif(($image_number6 > 23)&&($image_number6 < 32)){
	$cond2 = $cond2-1;

}elsif($image_number6 < 8){
	$cond3 = $cond3-1;

}elsif(($image_number6 > 7)&&($image_number6 < 16)){
	$cond4 = $cond4-1;
}
print OUT $file,"\t", "TIME_ERROR", "\n";

$start = $end;
}
if ($counter <=19){
	&toplevels12;
}else {
	$image_number ="";
	destroy $top12;
	$presented{$file} == 1;
	
	&toplevels13;
}
	}
	sub toperescape6{
			$mw ->update;
# 	$back -> raise(); 
# $top6->withdraw();
		$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);

if ($ercan <$timepassp){
print OUT $file,"\t", "U","\t", $ercan, "\n";
print OUT1 $file,"\t", "U","\t", $ercan, "\n";
$start = $end;
$counter++;
}else{
if (($image_number6 > 15)&&($image_number6 < 24)){
$cond1 = $cond1-1;
}elsif(($image_number6 > 23)&&($image_number6 < 32)){
	$cond2 = $cond2-1;

}elsif($image_number6 < 8){
	$cond3 = $cond3-1;

}elsif(($image_number6 > 7)&&($image_number6 < 16)){
	$cond4 = $cond4-1;
}
print OUT $file,"\t", "TIME_ERROR", "\n";

$start = $end;
}
if ($counter <=19){
	&toplevels12;
}else {
		$image_number ="";
	destroy $top12;
	$presented{$file} == 1;
	&toplevels13;
}

	} 	     

# 
# 
sub toplevels11{
	print OUT "\n********UYUMSUZ BLOK-1********\n";
	print OUT1 "\n********UYUMSUZ BLOK-1********\n";
$mw->bind('<Key-e>' => sub{});
$mw->bind('<Key-u>' => sub{});
$mw->bind('<Key-space>' => \&toplevels12);
		$mw ->update;
		$counter = 0;
		$cond3 = 0;
	 	$cond4 = 0;
	 	$cond1 = 0;
	 	$cond2 = 0;
$top11 = $mw -> Toplevel();
my $w = $top11->screenwidth;
my $h = $top11->screenheight;
$top11->overrideredirect (1);
$top11->MoveToplevelWindow (0,0);
$top11->geometry (join('x',$w,$h));



$top11->title("11");
$top11->configure( -background => "Black");

$mw ->update;



$top_tab11_1 = $top11 -> Label(-text=>$term_select[3],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> place(-x=>10,-y=>10);
			
			
$top_tab11_2 = $top11 -> Label(-text=>"$genderselect",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> place(-x=>10,-y=>50);
$righttopkt = $righttopkt - (length $term_select[4]);				
$top_tab11_3 = $top11 -> Label(-text=>$term_select[4],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> pack(-anchor => 'ne');	
$righttopdb = $righttopdb - (length $term_select[0]);				
$top_tab11_4 = $top11 -> Label(-text=>"$term_select[0]",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> pack(-anchor => 'ne');	
if ($num == 0){

# $image11 = $top11->Photo(-file => "talimat6.gif");
# $top11->Label(-image => $image11,-background => "Black")->pack(-pady => 150);
$top11->Label(-text => "@talimat_6", -background => "Black", -foreground => 'White', -font => ['courier', '13', 'bold'])->pack(-pady => 150);

}elsif($num == 1){
# $image11 = $top11->Photo(-file => "talimat3.gif");
# $top11->Label(-image => $image11,-background => "Black")->pack(-pady => 150);
$top11->Label(-text => "@talimat_3", -background => "Black", -foreground => 'White', -font => ['courier', '13', 'bold'])->pack(-pady => 150);

}
$mw->bind('<Key-Escape>' => sub{ exit });
		
		
$id = $top11->after(0, sub{});			
}

		
sub toplevels12{
$id->cancel;
	$mw ->update;
$top12 = $mw -> Toplevel();
my $w = $top12->screenwidth;
my $h = $top12->screenheight;
$top12->overrideredirect (1);
$top12->MoveToplevelWindow (0,0);
$top12->geometry (join('x',$w,$h));
# $mw->bind('<Key-space>' => \&toplevels3);
# $mw->bind('<Key-e>' => \&toper2); 
# $mw->bind('<Key-u>' => \&toperescape2);
$top12->title("1");
$top12->configure( -background => "Black");

$mw->bind('<Key-space>' => sub{});

$top_tab12_1 = $top12 -> Label(-text=>$term_select[3],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> place(-x=>10,-y=>10);
$top_tab12_2 = $top12 -> Label(-text=>"$genderselect",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> place(-x=>10,-y=>50);			

$righttopkt = $righttopkt - (length $term_select[4]);			
$top_tab12_3 = $top12 -> Label(-text=>$term_select[4],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> pack(-anchor => 'ne');	
$righttopdb = $righttopdb - (length $term_select[0]);				
$top_tab12_4 = $top12 -> Label(-text=>"$term_select[0]",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> pack(-anchor => 'ne');		
		
AGAIN6:


$image_number6 = int(rand(32));
if ($image_number6 <16) {
	$colorselect = 'Green';
}else{
	$colorselect = 'White';
}

if (($genderselectp == 2)&&(($image_number6 > 23)&&($image_number6 < 32))){
$file = "$image_number6".'_1'; 
}else{
$file = "$image_number6";
}
# $file = 'e.png';
if (($image_number6 > 15)&&($image_number6 < 24)){
$cond1++;
if ($cond1 > 5){
	goto AGAIN6;
} 
}elsif(($image_number6 > 23)&&($image_number6 < 32)){
	$cond2++;
	if ($cond2 > 5){
	goto AGAIN6;
}
}elsif($image_number6 < 8){
	$cond3++;
	if ($cond3 > 5){
	goto AGAIN6;
}
}elsif(($image_number6 > 7)&&($image_number6 < 16)){
	$cond4++;
	if ($cond4 > 5){
	goto AGAIN6;
}
}

$image = $listofnumbers{$file};
$top12->Label(-text => $image, -background => "Black", -foreground => "$colorselect", -font => ['courier', '30', 'bold'])->pack(-anchor => 'center', -expand => 1);	

$start = time();
$id = $top12->after($timepass, sub{$timer++; $top12->Label(-text=>$label_text[2], -font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Red')->pack(-pady => 100); });

# $imagetimer = $top12->Photo(-file => "timee.gif");
# 
# 
# $id = $top12->after($timepass, sub{$timer++; $top12->Label(-image => $imagetimer,-background => "Black")->pack(-pady => 100); });

if (($image_number6 > 15)&&($image_number6 < 24)){
 
$mw->bind('<Key-e>' => \&errore6); 
$mw->bind('<Key-u>' => \&toperescape6);
$mw ->update;
}elsif (($image_number6 > 23)&&($image_number6 < 32)){

$mw->bind('<Key-e>' => \&toper6); 
$mw->bind('<Key-u>' => \&erroru6);

$mw ->update;
}elsif (($image_number6 < 8)){

$mw->bind('<Key-e>' => \&toper6); 
$mw->bind('<Key-u>' => \&erroru6); 
$mw ->update;
}elsif (($image_number6 > 7)&&($image_number6 < 16)){

$mw->bind('<Key-e>' => \&errore6); 
$mw->bind('<Key-u>' => \&toperescape6);
$mw ->update;
}else{
	goto AGAIN6;
}




  
}

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # #TALiMAT YEDi # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 


sub errore7{
	$mw ->update;
$toperror7 = $mw -> Toplevel();
my $w = $toperror7->screenwidth;
my $h = $toperror7->screenheight;
$toperror7->overrideredirect (1);
$toperror7->MoveToplevelWindow (0,0);
$toperror7->geometry (join('x',$w,$h));

$mw->bind('<Key-u>' => \&toperescapeerror7);
$mw->bind('<Key-space>' => sub{});
$toperror7->title("1");
$toperror7->configure( -background => "Black");


# 
# $image = $toperror7->Photo(-file => "xe.gif");
# $toperror7->Label(-image => $image,-background => "Black")->pack(-pady => 150);
$toperror7->Label(-text => "X",-font => ['courier', '100', 'bold'], -background => "Black", -foreground => 'Red')->pack(-pady => 150);
$toperror7->Label(-text => "$label_text[5]",-font => ['courier', '30', 'bold'], -background => "Black", -foreground => 'Red')->pack(-anchor => 'center', -expand => 1);
$mw->bind('<Key-Escape>' => sub{ exit });
		    
	     }
	      sub toperescapeerror7{
# 	
# 		$cond4 = $cond4 - 1;
# 		$cond1 = $cond1 - 1;


		
		if(($image_number7 > 7)&&($image_number7 < 16)){
	$cond4 = $cond4 - 1;
}

if (($image_number7 > 15)&&($image_number7 < 24)){
	$cond1 = $cond1 - 1;
}
			      
		      	$mw ->update;
		     destroy $toperror7;
		     
		     $back -> raise();
		$top14->withdraw();
		$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if ($ercan >$timepassp){
$ercan = ("ERROR + TIME ERROR");
}else{
	$ercan = ("ERROR");
}
print OUT $file,"\t", $ercan, "\n";
$start = $end;
# $counter++;
if ($counter <=39){
	&toplevels14;
}else {
		$image_number ="";
	destroy $top14;
	$presented{$file} == 1;
	if ($num == 1) {
		$mw->bind('<Key-space>' => \&toplevels2); 
			$mw ->update;
	&toplevels1;
	}elsif ($num == 0){
	&toplevels15_0;
	}
}
# 		     &toperescape1;
	     }
	     
	     
sub erroru7{
	$mw ->update;
$toperror7 = $mw -> Toplevel();
my $w = $toperror7->screenwidth;
my $h = $toperror7->screenheight;
$toperror7->overrideredirect (1);
$toperror7->MoveToplevelWindow (0,0);
$toperror7->geometry (join('x',$w,$h));

$mw->bind('<Key-e>' => \&topererror7);
$mw->bind('<Key-space>' => sub{});
$toperror7->title("1");
$toperror7->configure( -background => "Black");



# $image = $toperror7->Photo(-file => "xi.gif");
# $toperror7->Label(-image => $image,-background => "Black")->pack(-pady => 150);
$toperror7->Label(-text => "X",-font => ['courier', '100', 'bold'], -background => "Black", -foreground => 'Red')->pack(-pady => 150);
$toperror7->Label(-text => "$label_text[6]",-font => ['courier', '30', 'bold'], -background => "Black", -foreground => 'Red')->pack(-anchor => 'center', -expand => 1);

$mw->bind('<Key-Escape>' => sub{ exit });
    
	     }
sub topererror7{
	destroy $toperror7;
# 		$cond3 = $cond3 - 1;
# 		$cond2 = $cond2 - 1;
		
	
if($image_number7 < 8){
	$cond3 = $cond3 - 1;
}

if(($image_number7 > 23)&&($image_number7 < 32)){
	$cond2 = $cond2 - 1;
}	
		
		
		$mw ->update;
# 	$back -> raise(); 
# $top6->withdraw();
$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if ($ercan >$timepassp){
$ercan = ("ERROR + TIME ERROR");
}else{
	$ercan = ("ERROR");
}
print OUT $file,"\t", $ercan, "\n";

$start = $end;
# $counter++;
if ($counter <=39){
	&toplevels14;
}else {
	$image_number ="";
	destroy $top14;
	$presented{$file} == 1;
	
	if ($num == 1) { 
		$mw->bind('<Key-space>' => \&toplevels2); 
			$mw ->update;
	&toplevels1;
	}elsif ($num == 0){
	&toplevels15_0;
	}
}
	
	
	
	
# 	&toper1;
	     }
	     
	     
	     

 sub toper7{
	 	$mw ->update;
	 	
# 	$back -> raise(); 
# $top6->withdraw();
$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);


if (($ercan <$timepassp)&&($counter <=39)){
print OUT $file,"\t", "E","\t", $ercan, "\n";
print OUT1 $file,"\t", "E","\t", $ercan, "\n";
$start = $end;
$counter++;
}else{
if (($image_number7 > 15)&&($image_number7 < 24)){
$cond1 = $cond1-1;
}elsif(($image_number7 > 23)&&($image_number7 < 32)){
	$cond2 = $cond2-1;

}elsif($image_number7 < 8){
	$cond3 = $cond3-1;

}elsif(($image_number7 > 7)&&($image_number7 < 16)){
	$cond4 = $cond4-1;
}
print OUT $file,"\t", "TIME_ERROR", "\n";

$start = $end;
}
if ($counter <=39){
	&toplevels14;
}else {
	$image_number ="";
	destroy $top14;
	$presented{$file} == 1;
	
	if ($num == 1) { 
		$mw->bind('<Key-space>' => \&toplevels2); 
			$mw ->update;
	&toplevels1;
	}elsif ($num == 0){
	&toplevels15_0;
	}
}
	}
	sub toperescape7{
			$mw ->update;
# 	$back -> raise(); 
# $top6->withdraw();
		$end = time();
$ercan = ("%.4f", $end - $start);
$ercan = sprintf("%.4f", $ercan);
if (($ercan <$timepassp)&&($counter <=39)){
print OUT $file,"\t", "U","\t", $ercan, "\n";
print OUT1 $file,"\t", "U","\t", $ercan, "\n";
$start = $end;
$counter++;
}else{
if (($image_number7 > 15)&&($image_number7 < 24)){
$cond1 = $cond1-1;
}elsif(($image_number7 > 23)&&($image_number7 < 32)){
	$cond2 = $cond2-1;

}elsif($image_number7 < 8){
	$cond3 = $cond3-1;

}elsif(($image_number7 > 7)&&($image_number7 < 16)){
	$cond4 = $cond4-1;
}
print OUT $file,"\t", "TIME_ERROR", "\n";

$start = $end;
}
if ($counter <=39){
	&toplevels14;
}else {
		$image_number ="";
	destroy $top14;
	$presented{$file} == 1;
	
	if ($num == 1) {
		$mw->bind('<Key-space>' => \&toplevels2); 
			$mw ->update; 
	&toplevels1;
	}elsif ($num == 0){
	&toplevels15_0;
	}
}

	} 	     

# 
# 
sub toplevels13{
	print OUT "\n********UYUMSUZ BLOK-2********\n";
	print OUT1 "\n********UYUMSUZ BLOK-2********\n";
$mw->bind('<Key-e>' => sub{});
$mw->bind('<Key-u>' => sub{});
$mw->bind('<Key-space>' => \&toplevels14);
		$mw ->update;
		$counter = 0;
		$cond3 = 0;
	 	$cond4 = 0;
	 	$cond1 = 0;
	 	$cond2 = 0;
$top13 = $mw -> Toplevel();
my $w = $top13->screenwidth;
my $h = $top13->screenheight;
$top13->overrideredirect (1);
$top13->MoveToplevelWindow (0,0);
$top13->geometry (join('x',$w,$h));
# $level ="toplevels4";

# $mw->bind('<Key-e>' => \&toper2); 
#  $mw->bind('<Key-u>' => \&toperescape);
$top13->title("13");
$top13->configure( -background => "Black");




$top_tab13_1 = $top13 -> Label(-text=>$term_select[3],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> place(-x=>10,-y=>10);
			
			
$top_tab13_2 = $top13 -> Label(-text=>"$genderselect",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> place(-x=>10,-y=>50);
$righttopkt = $righttopkt - (length $term_select[4]);			
$top_tab13_3 = $top13 -> Label(-text=>$term_select[4],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> pack(-anchor => 'ne');	
$righttopdb = $righttopdb - (length $term_select[0]);				
$top_tab13_4 = $top13 -> Label(-text=>"$term_select[0]",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> pack(-anchor => 'ne');	
if ($num == 0){

# $image13 = $top13->Photo(-file => "talimat7.gif");
# $top13->Label(-image => $image13,-background => "Black")->pack(-pady => 150);
$top13->Label(-text => "@talimat_7", -background => "Black", -foreground => 'White', -font => ['courier', '13', 'bold'])->pack(-pady => 150);

}elsif($num == 1){
# $image13 = $top13->Photo(-file => "talimat4.gif");
# $top13->Label(-image => $image13,-background => "Black")->pack(-pady => 150);
$top13->Label(-text => "@talimat_4", -background => "Black", -foreground => 'White', -font => ['courier', '13', 'bold'])->pack(-pady => 150);

}
$mw->bind('<Key-Escape>' => sub{ exit });
		
		
$id = $top13->after(0, sub{});			
}

		
sub toplevels14{
$id->cancel;
	$mw ->update;
$top14 = $mw -> Toplevel();
my $w = $top14->screenwidth;
my $h = $top14->screenheight;
$top14->overrideredirect (1);
$top14->MoveToplevelWindow (0,0);
$top14->geometry (join('x',$w,$h));
# $mw->bind('<Key-space>' => \&toplevels3);
# $mw->bind('<Key-e>' => \&toper2); 
# $mw->bind('<Key-u>' => \&toperescape2);
$top14->title("14");
$top14->configure( -background => "Black");

$mw->bind('<Key-space>' => sub{});

$top_tab8_1 = $top14 -> Label(-text=>$term_select[3],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> place(-x=>10,-y=>10);
$top_tab8_2 = $top14 -> Label(-text=>"$genderselect",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> place(-x=>10,-y=>50);			

$righttopkt = $righttopkt - (length $term_select[4]);			
$top_tab8_3 = $top14 -> Label(-text=>$term_select[4],
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Green')  -> pack(-anchor => 'ne');	
$righttopdb = $righttopdb - (length $term_select[0]);				
$top_tab8_4 = $top14 -> Label(-text=>"$term_select[0]",
			-font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'White')  -> pack(-anchor => 'ne');		
		
AGAIN7:


$image_number7 = int(rand(32));

if ($image_number7 <16) {
	$colorselect = 'Green';
}else{
	$colorselect = 'White';
}

if (($genderselectp == 2)&&(($image_number7 > 23)&&($image_number7 < 32))){
$file = "$image_number7".'_1'; 
}else{
$file = "$image_number7";
}

if (($image_number7 > 15)&&($image_number7 < 24)){
$cond1++;
if ($cond1 > 10){
	goto AGAIN7;
}
}elsif(($image_number7 > 23)&&($image_number7 < 32)){
	$cond2++;
	if ($cond2 > 10){
	goto AGAIN7;
}
}elsif($image_number7 < 8){
	$cond3++;
	if ($cond3 > 10){
	goto AGAIN7;
}
}elsif(($image_number7 > 7)&&($image_number7 < 16)){
	$cond4++;
	if ($cond4 > 10){
	goto AGAIN7;
}
}

$image = $listofnumbers{$file};
$top14->Label(-text => $image, -background => "Black", -foreground => "$colorselect", -font => ['courier', '30', 'bold'])->pack(-anchor => 'center', -expand => 1);


$start = time();
$id = $top14->after($timepass, sub{$timer++; $top14->Label(-text=>$label_text[2], -font => ['courier', '30', 'bold'], -background => 'Black', -foreground => 'Red')->pack(-pady => 100); });

# $imagetimer = $top14->Photo(-file => "timee.gif");
# 
# 
# $id = $top14->after($timepass, sub{$timer++; $top14->Label(-image => $imagetimer,-background => "Black")->pack(-pady => 100);});

if (($image_number7 > 15)&&($image_number7 < 24)){

 $mw->bind('<Key-e>' => \&errore7); 
$mw->bind('<Key-u>' => \&toperescape7);
$mw ->update;
}elsif (($image_number7 > 23)&&($image_number7 < 32)){
$mw->bind('<Key-e>' => \&toper7); 
$mw->bind('<Key-u>' => \&erroru7);

$mw ->update;
}elsif (($image_number7 < 8)){

$mw->bind('<Key-e>' => \&toper7); 
$mw->bind('<Key-u>' => \&erroru7);
$mw ->update; 
}elsif (($image_number7 > 7)&&($image_number7 < 16)){

$mw->bind('<Key-e>' => \&errore7); 
$mw->bind('<Key-u>' => \&toperescape7);
$mw ->update;
}else{
	goto AGAIN7;
}




  
}

   
	 




# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
sub toplevels20{
# 	$mw->withdraw();
$mw->bind('<Key-e>' => sub{});
$mw->bind('<Key-u>' => sub{});
$mw->bind('<Key-space>' => sub{});
	$mw->bind('<Key-Escape>' => sub{ exit });
	$mw->update;	    
$toplevels20 = $mw -> Toplevel();
my $w = $toplevels20->screenwidth;
my $h = $toplevels20->screenheight;
$toplevels20->overrideredirect (1);
$toplevels20->MoveToplevelWindow (0,0);
$toplevels20->geometry (join('x',$w,$h));
# $level ="toplevels4";

# $mw->bind('<Key-e>' => \&toper2); 
#  $mw->bind('<Key-u>' => \&toperescape);
$toplevels20->title("13");
$toplevels20->configure( -background => "Black");
# $sonekran = $toplevels20->Photo(-file => "sonekran.gif");
# # # # # # # # # # # # 
# Label(-text => "$label_text[0]", -background => "Black")->pack(-pady => 20);
# $sonekranlab = $toplevels20->Label(-text => $image, -background => "Black", -foreground => 'White', -font => ['courier', '30', 'bold'])->pack(-anchor => 'center', -expand => 1);

$sonekranlab = $toplevels20->Label(-text => "$label_text[3] \n $label_text[4] ", -background => "Black", -foreground => 'White', -font => ['courier', '12', 'bold'])->pack(-anchor => 'center', -expand => 1);

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
$continue = $toplevels20->Button
    (-text => "BiTiR", 
     -command => sub {
	     close OUT;
	     close OUT1;
	     if ($sign eq "comma"){
		 open OUT2, ">>iatresults_bulk_comma.txt" || (die "iatresults.txt");
 		 open OUT3, ">>iatresults_error_free_comma.txt" || (die "iatresults.txt");
		      open IN10, "iatresults_bulk.txt" || (die "iatresults.txt");
		      open IN20, "iatresults_error_free.txt" || (die "iatresults.txt");
		      @lines1=<IN10>;
		      @lines2=<IN20>;
close IN10;
close IN20;
 foreach  my $line1 (@lines1){
	 chomp $line1;
	 $line1 =~ s/\./\,/g;
	 $line1 =~ s/\,txt/\.txt/g;
	 print OUT2 $line1, "\n";
	 

}
 foreach  my $line2 (@lines2){
	 chomp $line2;
	 $line2 =~ s/\./\,/g;
	 $line2 =~ s/\,txt/\.txt/g;
     print OUT3 $line2, "\n";
}		     
close OUT2;
close OUT3;	 
}    
exit;
	     
	     })->pack(-anchor => 'center', -expand => 1)
# 	     place(-x=>300,-y=>320);


 }   
	


MainLoop;

