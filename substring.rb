dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

def substrings(input_words, dictionary)
  # return a hash listing each substring, case insensitively,
  # that was found in the original string, and how many times
  results = []
  dictionary.each do |word|
    matched_word = input_words.downcase.scan(word)
    unless matched_word.empty?
      results.push(matched_word)
    end
  end

  final_result = {}
  results.each do |word_result|
    final_result[word_result[0]] = word_result.length
  end
  return final_result
end

p substrings("Howdy partner, sit down! How's it going?", dictionary)