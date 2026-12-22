# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name code_puppy
# @brief Settings and aliases for the code-puppy agent.
# @repository https://github.com/johnstonskj/zsh-code_puppy-plugin
# @version 0.1.0
# @copyright Copyright (c) 2026 Simon Johnston <johnstonskj@gmail.com>
#
# @description
#
# Manage the code-puppy home env-var and alias.
#
# ### Public Variables
#
# * **CODE_PUPPY_HOME**: location for the code-puppy virtual environment.
#

typeset -gi EC_SUCCESS
typeset -g CODE_PUPPY_HOME

#
# @description
#
# Called when the plugin is loaded, allows for additional actions beyond those performed by
# the plugin manager.
#
# @noargs
#
code_puppy_plugin_init() {
    builtin emulate -L zsh

    @zplugins_envvar_save code_puppy CODE_PUPPY_HOME
    CODE_PUPPY_HOME=${CODE_PUPPY_HOME:-"${HOME}/.code-puppy-venv"}

    @zplugins_add_to_path code_puppy "${CODE_PUPPY_HOME}/bin"    
    @zplugins_define_alias code_puppy dipshit $(which code-puppy)

    return ${EC_SUCCESS}
}

#
# @description
#
# Called when the plugin is unloaded to clean up after itself.
#
# @noargs
#
code_puppy_plugin_unload() {
    builtin emulate -L zsh

    @zplugins_envvar_restore code_puppy CODE_PUPPY_HOME

    return ${EC_SUCCESS}
}
