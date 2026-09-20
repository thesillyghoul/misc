cmd := $(strip $(firstword $(ARGS)))
opt := $(strip $(wordlist 2, $(words $(ARGS)), $(ARGS)))

include cmd/lib.mk
include cmd/tmp.mk

vcc := $(filter $(cmd),$(aot))
vce	:= $(filter $(cmd),$(exe))
vci := $(filter $(cmd),$(otf))

itr	:= $($(cmd)) $(opt)
ctr	:= $($(cmd)) && $(bin)

cvc	:= $(if $(vce),lib,tmp)
fvc := $(if $(cmd),$(if $(or $(vci),$(vce)),$(itr),$(if $(vcc),$(ctr))),$(bin))

src	:= $(if $(vci),./tmp/main.$(cmd),$(if $(vcc),./tmp/main))
dst	:= $(if $(vci),./lib/$(opt).$(cmd),$(if $(vcc),./lib/$(opt)))

.PHONY: dev build

dev:
	@ $(if $(and $(cvc),$(fvc)),cd $(cvc) && $(fvc),echo missing_cd_parameter)

build: dev
	@ $(if $(and $(src),$(dst)),cp -i $(src) $(dst),echo missing_cp_parameter)
