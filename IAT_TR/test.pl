use Tk;
use Encode;  # Import the Encode module
# use utf8;    # Enable UTF-8 encoding for your script
open IN3, "text.txt" || (die "text.txt");
@label_texts=<IN3>;
$termcount = 0;
foreach $label_text (@label_texts){
	chomp $label_text;
	$label_text[$termcount]= decode('utf-8', $label_text);
	$termcount++;
}

# Create the main window
$mw = MainWindow->new;
my $w = $mw->screenwidth;
my $h = $mw->screenheight;
$mw->overrideredirect (1);
$mw->MoveToplevelWindow (0,0);
$mw->geometry (join('x',$w,$h));
# Create a label widget to display Turkish characters
$label_text = "Merhaba dünya";
  $label_text = decode('utf-8', $label_text);
$mw->Label(-text => "$label_text[7]", -font => ['courier', '18', 'bold'])->pack(-anchor => 'center', -expand => 1);
 $exit = $mw->Button(-text=>"KAPAT", -font => ['courier', '14', 'bold'],
     -command => sub {exit;
}
	     
	     )->pack(-anchor => 'center', -expand => 1);
MainLoop;