# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/receiver'

class ReceiverTest < Minitest::Test
  def test_delivers_complete_records_before_a_partial_record
    ids = []
    receiver = Receiver.new { |id| ids << id }

    receiver.receive('')
    receiver.receive(%({"id":"a"}\n{"id":"b"}\n{"id":))
    assert_equal %w[a b], ids

    receiver.receive('')
    receiver.receive(%("c"}\n))
    assert_equal %w[a b c], ids
  end
end
