#!/usr/bin/perl

use strict;
use warnings;

use 5.016;

use Mail::Box::Manager;

my $mgr = Mail::Box::Manager->new;

# my $folder = $mgr->open($filename);

$mgr->registerType( MH => 'Mail::Box::MH' );
my $trash = $mgr->open( 'trash-bak-1', access => 'rw' );
my $large =
    $mgr->open( 'trash-new', access => 'a', create => 1, type => "MH", );

my %discard = (
    map { $_ => 1 } (
        '<perl5-porters.perl.org>', '<vim_use.googlegroups.com>',
        '<vim_dev.googlegroups.com>',
    )
);

my $count_removed = 0;
my $count         = 0;
foreach my $message ( $trash->messages )
{
    print "Processed: ", ( ++$count ), "\n";
    if ( exists( $discard{ $message->get('List-Id') // '' } ) )
    {
        print "Removed ", ( ++$count_removed ), "\n";
    }
    else
    {
        $mgr->moveMessage( $large, $message );
    }
}

$trash->close;
$large->close;

__END__

=head1 COPYRIGHT & LICENSE

Copyright 2026 by Shlomi Fish

This program is distributed under the MIT / Expat License:
L<http://www.opensource.org/licenses/mit-license.php>

Permission is hereby granted, free of charge, to any person
obtaining a copy of this software and associated documentation
files (the "Software"), to deal in the Software without
restriction, including without limitation the rights to use,
copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the
Software is furnished to do so, subject to the following
conditions:

The above copyright notice and this permission notice shall be
included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES
OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND
NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT
HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY,
WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
OTHER DEALINGS IN THE SOFTWARE.

=cut
