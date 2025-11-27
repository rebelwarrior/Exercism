module NucleotideCount
  def self.nucleotide_counts(nucleotides : String) : Hash(Char, Int32)
    if nucleotides.matches?(/[^ACGT]/)
      raise(ArgumentError.new)
    end
    {'A' => 0, 'C' => 0, 'G' => 0, 'T' => 0}
      .merge(nucleotides.chars.tally)
  end
end
