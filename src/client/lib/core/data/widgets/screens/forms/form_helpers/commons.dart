bool isEmpty(String? value)
{
  return (value == null || value.trim().isEmpty);
}

bool isUnderMin(String value, int min)
{
  return (value.length < min);
}