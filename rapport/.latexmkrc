# .latexmkrc - configuration latexmk pour le rapport

# Activation de la prise en charge des glossaires
add_cus_dep('glo', 'gls', 0, 'makeglossaries');
add_cus_dep('acn', 'acr', 0, 'makeglossaries');

sub makeglossaries {
    my ($base_name, $path) = fileparse($_[0]);
    my $return = system "makeglossaries", $base_name;
    return $return;
}

# Extensions à nettoyer avec `latexmk -c`
$clean_ext .= ' acr acn alg glo gls glg ist';
