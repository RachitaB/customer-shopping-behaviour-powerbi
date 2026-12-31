// Name this query Clean. Edit the file path.
let
  Source = Csv.Document(File.Contents("C:\PowerBI-Project\Dataset\shopping_behavior.csv"), [Delimiter=",", Encoding=65001]),
  Headers = Table.PromoteHeaders(Source),
  Renamed = Table.RenameColumns(Headers, {{"Purchase Amount (USD)", "Amount"}}),
  Typed = Table.TransformColumnTypes(Renamed, {{"Customer ID", Int64.Type}, {"Age", Int64.Type}, {"Amount", Currency.Type}, {"Review Rating", type number}, {"Previous Purchases", Int64.Type}}, "en-US"),
  Freq = Table.ReplaceValue(Typed, "Fortnightly", "Bi-Weekly", Replacer.ReplaceValue, {"Frequency of Purchases"}),
  Freq2 = Table.ReplaceValue(Freq, "Every 3 Months", "Quarterly", Replacer.ReplaceValue, {"Frequency of Purchases"}),
  AgeGroup = Table.AddColumn(Freq2, "Age Group", each if [Age] <= 25 then "18-25" else if [Age] <= 40 then "26-40" else if [Age] <= 55 then "41-55" else "56+", type text),
  Segment = Table.AddColumn(AgeGroup, "Customer Segment", each if [Previous Purchases] <= 10 then "New (1-10)" else if [Previous Purchases] <= 25 then "Returning (11-25)" else "Loyal (26+)", type text)
in
  Segment
