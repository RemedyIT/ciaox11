#--------------------------------------------------------------------
# @file    port.rb
# @author  Marijke Hengstmengel
#
# @brief   visitor class(es)
#
# @copyright Copyright (c) Remedy IT Expertise BV
#----------------------------------------------------------------------
require 'ridlbe/c++11/visitors/interface'
require 'ridlbe/ccmx11/visitors/mixins/ccm_names'

module IDL
  module CCMX11
    # Reopen PortVisitor class to add AMI4CCM specifics
    class PortVisitor < Cxx11::NodeVisitorBase
      # The '#pragma ami4ccm receptacle' names the receptacle with its scoped IDL
      # name so compare against that and not the (possibly escaped) C++ name
      def is_ami4ccm_port?
        (port_type == :receptacle && properties[:ami4ccm_receptacles].include?(node.scoped_name)) ? true : false
      end

      def gen_reply_handler_exec(extra_props = {})
        visit_template('reply_handler', extra_props)
      end

      def ami4ccm_rh_executor
        "AMI4CCM_#{interface_type.cxxname}ReplyHandler_#{cxxname}_i"
      end
    end
  end
end
