# frozen_string_literal: true

require_relative "helper"

class TestYS1Hash < Minitest::Test
  # Set up a sample hash representing Ruby info
  def setup
    @ruby_info = { "version" => "4.0.0", "release_date" => "2025-12-25" }
  end

  # Test converting a hash to a dynamic class and checking attribute values
  def test_to_anon_class
    instance = @ruby_info.to_anon_class.new

    @ruby_info.each do |key, value|
      assert_equal(value, instance.send(key))
    end
  end

  # Test defining an additional method on the dynamic class
  def test_extra
    klass = @ruby_info.to_anon_class

    klass.define_method(:new_method) do
      "ver. #{version}"
    end

    assert_equal("ver. 4.0.0", klass.new.new_method)
  end

  # Test normalizing a key with a single space
  def test_to_anon_class_key_with_space
    instance = { "first name" => "Alice" }.to_anon_class.new

    assert_equal("Alice", instance.first_name)
    assert_equal("Alice", instance.instance_variable_get(:@first_name))
  end

  # Test normalizing a key with multiple consecutive spaces
  def test_to_anon_class_key_with_multiple_spaces
    instance = { "first  name" => "Alice" }.to_anon_class.new

    assert_equal("Alice", instance.first_name)
  end

  # Test normalizing a key with a tab
  def test_to_anon_class_key_with_tab
    instance = { "first\tname" => "Alice" }.to_anon_class.new

    assert_equal("Alice", instance.first_name)
  end

  # Test normalizing a key with a newline
  def test_to_anon_class_key_with_newline
    instance = { "first\nname" => "Alice" }.to_anon_class.new

    assert_equal("Alice", instance.first_name)
  end

  # Test normalizing a key with mixed whitespace
  def test_to_anon_class_key_with_mixed_whitespace
    instance = { "first \t\n name" => "Alice" }.to_anon_class.new

    assert_equal("Alice", instance.first_name)
  end

  # Test normalizing a key with leading and trailing whitespace
  def test_to_anon_class_key_with_leading_and_trailing_whitespace
    instance = { " name " => "Alice" }.to_anon_class.new

    assert_equal("Alice", instance.send(:_name_))
    assert_equal("Alice", instance.instance_variable_get(:@_name_))
  end

  # Test normalizing a symbol key with a space
  def test_to_anon_class_symbol_key_with_space
    instance = { "first name": "Alice" }.to_anon_class.new

    assert_equal("Alice", instance.first_name)
  end

  # Test writing through the normalized accessor
  def test_to_anon_class_key_with_space_writer
    instance = { "first name" => "Alice" }.to_anon_class.new
    instance.first_name = "Bob"

    assert_equal("Bob", instance.first_name)
  end
end
