require 'verbs'

module ActiveRecord
  module Events
    # Verbs (up to 3.1.0) modifies the result of `Symbol#to_s` in place, which
    # raises a `FrozenError` since Ruby 4.1, where that string is frozen.
    #
    # Can be removed once a fixed version of Verbs is released and required.
    module VerbsPatch
      private

      def regular_preterite_for(verb)
        super(verb.is_a?(Symbol) ? verb.to_s.dup : verb)
      end
    end
  end
end

if :verb.to_s.frozen?
  Verbs::Conjugator.singleton_class.prepend(ActiveRecord::Events::VerbsPatch)
end
