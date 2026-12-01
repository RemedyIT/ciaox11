#--------------------------------------------------------------------
# @file    sequence.rb
# @author  Johnny Willemsen
#
# @brief   PSDD4CCM sequence visitor extensions
#
# @copyright Copyright (c) Remedy IT Expertise BV
#--------------------------------------------------------------------
require 'ridlbe/c++11/visitors/sequence'

module IDL
  module Cxx11
    # Reopen SequenceVisitor class to add PSDD4CCM specifics
    class SequenceVisitor
      # fully scoped C++ type of the sequence element, used by the
      # psdd traits template (no longer provided by the TAOX11 backend)
      def scoped_element_cxxtype
        self._resolved_idltype.basetype.cxx_type
      end
    end
  end
end
