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
# Manage the code-puppy name and alias, this includes creating a config file if one
# doesn't exist.
#
# ### Public Variables
#
# * **CODE_PUPPY_NAME**: name for the code-puppy default instance.
#

typeset -gi EC_SUCCESS

typeset -g CODE_PUPPY_NAME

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

    zplugins_envvar_save code_puppy CODE_PUPPY_NAME
    CODE_PUPPY_NAME=${CODE_PUPPY_NAME:-rover}

    zplugins_define_alias code_puppy dipshit $(which code-puppy)

    local config_file="$(xdg_config_for code_puppy create)/puppy.cfg"

    if [[ ! -f "${config_file}" ]]; then
        local name="$(git config user.name |cut -d' ' -f1)" || "Master"
        cat << EOF > ${config_dir}
[puppy]
puppy_name = dipshit
owner_name = Simon
EOF
    fi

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

    zplugins_envvar_restore code_puppy CODE_PUPPY_NAME

    return ${EC_SUCCESS}
}
