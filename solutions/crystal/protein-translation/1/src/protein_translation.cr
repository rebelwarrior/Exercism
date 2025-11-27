class ProteinTranslation
  def self.codons : Hash(String, String)
    {
      "AUG" => "Methionine",
      "UUU" => "Phenylalanine",
      "UUC" => "Phenylalanine",
      "UUA" => "Leucine",
      "UUG" => "Leucine",
      "UCU" => "Serine",
      "UCC" => "Serine",
      "UCA" => "Serine",
      "UCG" => "Serine",
      "UAU" => "Tyrosine",
      "UAC" => "Tyrosine",
      "UGU" => "Cysteine",
      "UGC" => "Cysteine",
      "UGG" => "Tryptophan",
      "UAA" => "STOP",
      "UAG" => "STOP",
      "UGA" => "STOP",
    }
  end

  def self.proteins(sequence : String) : Array(String)
    sequence
      .split(/([a-z]{3,3})/i)
      .map { |codon| self.codons.fetch(codon, nil) }
      .compact
      .take_while { |protein| protein != "STOP" }
  end
end
