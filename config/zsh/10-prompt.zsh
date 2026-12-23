# Custom agnoster prompt segments

prompt_distrobox() {
    if [ -n "$CONTAINER_ID" ]; then
        prompt_segment 202 white " "
    fi
}

build_prompt() {
    RETVAL=$?
    prompt_status
    prompt_distrobox
    prompt_virtualenv
    prompt_context
    prompt_dir
    prompt_git
    prompt_bzr
    prompt_hg
    prompt_end
}
