Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29835606A322
	for <cocci@archiver.kernel.org>; Tue, 15 Dec 2026 07:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=O2++mh6S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:to:cc:references:from:
   in-reply-to:content-transfer-encoding:subject:reply-to:
   sender:list-id:list-help:list-subscribe:list-unsubscribe:
   list-post:list-owner:list-archive;
  bh=SzGoBzrAbPlDwNYv/OyMMMH56TWHREmRTeSYDT2j9ko=;
  b=O2++mh6SwiRKbNPFQrIJeyGMbP5gWDvSE3RlNkWnxYxr0OAhDgOi/GpG
   eA6G9c1UuwaF4eSOlOk3TPFnZBCJswz/87qgpLdIQDjOZb4xefJumvWZJ
   pg+HInsipfhjM8foFsY28OJrTquiNo6gogdgcOWK5Ky4VsTCLzcB9yglP
   w=;
X-CSE-ConnectionGUID: y8Q+OlaDSmGitvSBhWjzgw==
X-CSE-MsgGUID: ++lzSmmHSoKtCRA6G2VsKg==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=Pass smtp.mailfrom=cocci-owner@inria.fr; spf=None smtp.helo=postmaster@prod-sympa-app.inria.fr
Received-SPF: Pass (mail2-relais-roc.national.inria.fr: domain of
  cocci-owner@inria.fr designates 128.93.162.27 as permitted
  sender) identity=mailfrom; client-ip=128.93.162.27;
  receiver=mail2-relais-roc.national.inria.fr;
  envelope-from="cocci-owner@inria.fr";
  x-sender="cocci-owner@inria.fr"; x-conformance=spf_only;
  x-record-type="v=spf1"; x-record-text="v=spf1
  ip4:128.93.142.0/24 ip4:192.134.164.0/24 ip4:128.93.162.160
  ip4:128.93.162.3 ip4:128.93.162.88 ip4:128.93.162.27 mx ~all"
Received-SPF: None (mail2-relais-roc.national.inria.fr: no sender
  authenticity information available from domain of
  postmaster@prod-sympa-app.inria.fr) identity=helo;
  client-ip=128.93.162.27;
  receiver=mail2-relais-roc.national.inria.fr;
  envelope-from="cocci-owner@inria.fr";
  x-sender="postmaster@prod-sympa-app.inria.fr";
  x-conformance=spf_only
X-IronPort-AV: E=Sophos;i="6.29,102,1794870000"; 
   d="scan'208";a="310516412"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 15 Dec 2026 08:13:10 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id 837538165F; Tue, 15 Dec 2026 08:13:10 +0100 (CET)
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 509BB80D26
	for <cocci@sympa.inria.fr>; Tue, 15 Dec 2026 07:33:06 +0100 (CET)
X-CSE-ConnectionGUID: ThduhpZPSsCgMUazUSS3GQ==
X-CSE-MsgGUID: 6LcXaK8OSkWLmDokylYl8w==
IronPort-SDR: 6b20df21_8iz65VGwPfmOVi7Ar8iS1bQqefw9kfHD6hQEdvVi5uAi5TD
 opn41y8x3kF+k3sZIrNLRSHIk6CW5EjZirSjWNg==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0GhAQDa3iBrhbaaTQ1aDhABAQsSDIIFC4IYKYELYTMHC?=
 =?us-ascii?q?EmEWpF0AxOeFoE/PQIPAQMBUQoBAgQBAQECBIFLgzMCjiUCHwYBBDAJDgECB?=
 =?us-ascii?q?AMCAwEBAQEBAQEBAQEBCwEBAQQBAQECAQECBAMBAQEBAhABAQEBQEmGTw2MG?=
 =?us-ascii?q?oElUQ1IAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBEQINXgEeAQEBAQIBERIVC?=
 =?us-ascii?q?AEBLgkBBAsLGAICJgICVgYLCAIBAYImWAGCIgckJwYCDKlbAYdWAQECiht6g?=
 =?us-ascii?q?TKBAYIMAQEG3DWBawMGFAGBCi6IYgGFYoM2aXonFQEFgQaBB4EVJw6Cdz6EH?=
 =?us-ascii?q?zmDR4JqgiaBDIFyjjeKIVJ4HANZLAFVExcLBwWBJUMDgQYjSwUtHYEjOw8IE?=
 =?us-ascii?q?R5YGwYFEiAqQENbgRKBA1uBKyZdAQIfRC0VgXUCglCBIwJbAgFGQQ4HRVMJJ?=
 =?us-ascii?q?UMSRyQiCBIJARMaLAqBGjU8CSY/FQxbDAgDGgUaJgIfCAILAgxyKBEQEx0cJ?=
 =?us-ascii?q?C8FFyY8GweBDCccGxcOAigGFSELgQkaBQdtBxcnB209NwoLGUGWPoMfAVc2B?=
 =?us-ascii?q?iZGOw8Qcx8LkyaDBI0ZgTZooRSELYwmlUAGDwQvhASNFIZSjziDUZkIglmJO?=
 =?us-ascii?q?IF6lh6EcIIaOoFcMxMPGxWDIlADGQ+OIhmDaYUTiiG+Vz01AgE6AgcCBw4DC?=
 =?us-ascii?q?4VEAQGBA4swI4FOAQE?=
IronPort-PHdr: A9a23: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
 cYlblrSUkEk1ryKEBoVc8HFLFMMB/c=
IronPort-Data: A9a23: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
 Z86eodV312r5w==
IronPort-HdrOrdr: A9a23:gHzLcatbuMxCylq/bc37pUvt7skDWtV00zEX/kB9WHVpmwKj5q
 KTdYcgpHvJYVEqKQkdcLG7SdC9qRG1z/RICOwqUItKMzOIhILFFvAE0WKm+UyHJ8SczIBgPM
 VbH5SWYeeYZTNHZITBkWyF+r0boOVvnprY5ts2g00NcehzUdAb0+5mMHfhLnFL
X-Talos-CUID: 9a23:3Uv8O296/2Z3Wh4CkmyVv3IUFt0lak/l92z7LGqFAHRUc4bOZmbFrQ==
X-Talos-MUID: 9a23:FGYzCgRvrXLAJwIWRXSyoDpSPeQ4xJ+tN2QIvZIFqs21MXxvbmI=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,102,1794870000"; 
   d="scan'208";a="165687615"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDHZB/QpKm/PJQqPkL+DWKl9NbJMJ/mPGuxwt8?=
 =?us-ascii?q?j0IpPa7JhtiqeR/OdAWi5NJDxyYMPmLc/STRiKHCDAd+FhCPMqA0zHT+?=
 =?us-ascii?q?48HB4YVRaEE/VqI+ZLGfDwHIKg4j2Ac3cCJG8ljZv/r/u+ty3jDTbwHm?=
 =?us-ascii?q?AfnOCJ/MqcKFueO/nCrMxDzw=3D=3D?=
Received: from linux.microsoft.com ([13.77.154.182])
  by mail3-smtp-sop.national.inria.fr with ESMTP; 15 Dec 2026 07:33:05 +0100
Received: from [192.168.1.10] (unknown [52.172.102.253])
	by linux.microsoft.com (Postfix) with ESMTPSA id DBED420B716B;
	Mon, 14 Dec 2026 22:32:53 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com DBED420B716B
Message-ID: <a5553fdf-a737-4ea7-a6a9-1a8c029bb329@linux.microsoft.com>
Date: Tue, 15 Dec 2026 12:02:57 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
Cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr,
 Julia.Lawall@inria.fr, tglx@kernel.org, peterz@infradead.org
References: <20261207092913.538214-1-ptsm@linux.microsoft.com>
 <axpnMVvGE_n6NGlV@csail.mit.edu>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <axpnMVvGE_n6NGlV@csail.mit.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Validation-by: julia.lawall@inria.fr
Subject: Re: [cocci] [PATCH] scripts/coccinelle: add check for cpuhp state
 name suffixes
Reply-To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
X-Loop: cocci@inria.fr
X-Sequence: 3841
Precedence: list
Precedence: bulk
Sender: cocci-request@inria.fr
X-no-archive: yes
List-Id: <cocci.inria.fr>
List-Help: <https://sympa.inria.fr/sympa/help>, <mailto:sympa_inria@inria.fr?subject=HELP>
List-Subscribe: <https://sympa.inria.fr/sympa/subscribe/cocci>, <mailto:sympa_inria@inria.fr?subject=SUB%20cocci>
List-Post: <mailto:cocci@inria.fr>
List-Owner: <mailto:cocci-request@inria.fr>
List-Archive: <https://sympa.inria.fr/sympa/arc/cocci>
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/mNZoQQ38HzZtOEW_DTSKmg>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1



On 10-12-2026 14:17, Srivatsa S. Bhat wrote:
> Hi Prasanna,
> 
> On Mon, Dec 07, 2026 at 01:29:13AM -0800, Prasanna Kumar T S M wrote:
>> CPU hotplug state names passed to cpuhp_setup_state*() are exposed via
>> /sys/devices/system/cpu/hotplug/states. Several callers pass phase
>> suffixes that do not match the cpuhp_state phase they register under.
>>
>> Add a Coccinelle report-mode script to flag mismatches between the
>> registered enum cpuhp_state and the state name suffix.
>>
>> There are several cpuhp_setup_state*() callers intentionally use
>> descriptive names (such as scs:scs_cache or x86/splitlock) without a
>> :<phase> suffix. Flagging every name that lacks a phase suffix produces
>> false-positive noise in make coccicheck. So restrict the check to names
>> that end with a known phase suffix that conflicts with the registered
>> cpuhp_state.
>>
> 
> Can you please share what was the output from running this script on mainline?
> In my setup, it didn't flag anything:
> 
> $ make coccicheck MODE=report COCCI=scripts/coccinelle/api/cpuhp_state_name.cocci J=8
> 
> Please check for false positives in the output before submitting a patch.
> When using "patch" mode, carefully review the patch before submitting it.
> 
> You have not explicitly specified the debug file to use.
> Using default "/dev/null" as debug file.
> Debug logs will be printed to stdout.
> You can specify the debug file with "make coccicheck DEBUG_FILE=<debug_file>"
> 
> /usr/bin/spatch -D report --no-show-diff --very-quiet --cocci-file
> scripts/coccinelle/api/cpuhp_state_name.cocci --no-includes --include-headers
> --dir . -I ./arch/x86/include -I ./arch/x86/include/generated -I ./include -I
> ./include -I ./arch/x86/include/uapi -I ./arch/x86/include/generated/uapi -I
> ./include/uapi -I ./include/generated/uapi --include
> ./include/linux/compiler-version.h --include ./include/linux/kconfig.h --jobs 8
> --chunksize 1
> $
> 

I am seeing the below output:

$ make coccicheck COCCI=scripts/coccinelle/api/cpuhp_state_name.cocci 
MODE=report J=1

Please check for false positives in the output before submitting a patch.
When using "patch" mode, carefully review the patch before submitting it.

You have not explicitly specified the debug file to use.
Using default "/dev/null" as debug file.
Debug logs will be printed to stdout.
You can specify the debug file with "make coccicheck 
DEBUG_FILE=<debug_file>"

/usr/bin/spatch -D report --no-show-diff --very-quiet --cocci-file 
scripts/coccinelle/api/cpuhp_state_name.cocci --no-includes --dir . -I 
./arch/x86/include -I ./arch/x86/include/generated -I ./include -I 
./include -I ./arch/x86/include/uapi -I 
./arch/x86/include/generated/uapi -I ./include/uapi -I 
./include/generated/uapi --include ./include/linux/compiler-version.h 
--include ./include/linux/kconfig.h
./arch/riscv/kernel/cpu.c:224:7-24: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "riscv/cpuinfo:starting" (expected suffix 
(':online',))
./arch/arm/common/bL_switcher.c:779:7-32: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "arm/bl:predown" (expected suffix 
(':online',))
./kernel/time/tick-sched.c:698:7-32: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "kernel/nohz:predown" (expected suffix 
(':online',))
./lib/debugobjects.c:1581:1-26: WARNING: cpuhp state 
CPUHP_DEBUG_OBJ_DEAD uses name "object:offline" (expected suffix (':dead',))
./drivers/tee/optee/smc_abi.c:1156:6-23: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "optee/pcpu-notif:starting" (expected 
suffix (':online',))
./drivers/firmware/arm_ffa/driver.c:2051:7-24: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "ffa/pcpu-irq:starting" (expected suffix 
(':online',))
./drivers/powercap/dtpm_cpu.c:295:7-24: WARNING: cpuhp state 
CPUHP_AP_DTPM_CPU_DEAD uses name "dtpm_cpu:offline" (expected suffix 
(':dead',))
./drivers/soc/xilinx/xlnx_event_manager.c:663:1-18: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "soc/event:starting" (expected suffix 
(':online',))
./drivers/leds/trigger/ledtrig-cpu.c:166:7-24: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "leds/trigger:starting" (expected suffix 
(':online',))
./drivers/mailbox/zynqmp-ipi-mailbox.c:866:1-18: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "mailbox/sgi:starting" (expected suffix 
(':online',))
./drivers/clocksource/timer-nxp-stm.c:470:8-25: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "STM timer:starting" (expected suffix 
(':online',))
./drivers/clocksource/timer-rtl-otto.c:288:8-25: WARNING: cpuhp state 
CPUHP_AP_REALTEK_TIMER_STARTING uses name "timer/realtek:online" 
(expected suffix (':starting',))
./drivers/clocksource/timer-econet-en751221.c:161:1-18: WARNING: cpuhp 
state CPUHP_AP_ONLINE_DYN uses name "clockevents/econet/timer:starting" 
(expected suffix (':online',))
./drivers/clocksource/timer-nxp-pit.c:329:8-25: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "PIT timer:starting" (expected suffix 
(':online',))
./drivers/clocksource/timer-rzn1.c:368:7-24: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "clockevents/rzn1/global_timer:starting" 
(expected suffix (':online',))
./drivers/hwtracing/coresight/coresight-core.c:2041:7-32: WARNING: cpuhp 
state CPUHP_AP_ARM_CORESIGHT_ONLINE uses name "arm/coresight-core:dying" 
(expected suffix (':online',))
./drivers/irqchip/irq-riscv-aplic-direct.c:316:3-20: WARNING: cpuhp 
state CPUHP_AP_ONLINE_DYN uses name "irqchip/riscv/aplic:starting" 
(expected suffix (':online',))
./drivers/cpuidle/cpuidle-psci.c:210:7-32: WARNING: cpuhp state 
CPUHP_AP_CPU_PM_STARTING uses name "cpuidle/psci:online" (expected 
suffix (':starting',))
./drivers/cpuidle/cpuidle-riscv-sbi.c:177:7-32: WARNING: cpuhp state 
CPUHP_AP_CPU_PM_STARTING uses name "cpuidle/sbi:online" (expected suffix 
(':starting',))

I am not sure whether environment difference is playing a role here.

$ spatch --version
spatch version 1.1.1 compiled with OCaml version 4.13.1
Flags passed to the configure script: --prefix=/usr --sysconfdir=/etc 
--libdir=/usr/lib --enable-ocaml --enable-python --enable-opt
OCaml scripting support: yes
Python scripting support: yes
Syntax of regular expressions: PCRE

> Then I made the following fix on top of your patch, and that ended up showing
> results:
> 
> 
> diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci b/scripts/coccinelle/api/cpuhp_state_name.cocci
> index 26c2bd3f16ee..182ce79cdc02 100644
> --- a/scripts/coccinelle/api/cpuhp_state_name.cocci
> +++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
> @@ -7,14 +7,14 @@
>   virtual report
>   
>   @r1@
> -identifier fn =~ "^cpuhp_setup_state(_nocalls)?(_cpuslocked|_multi)?$";
> +identifier fn =~ "^cpuhp_setup_state\(_nocalls\)?\(_cpuslocked\|_multi\)?$";
>   expression state, label, startup, teardown;
>   position p;
>   @@
>   fn@p(state, label, startup, teardown)
>   
>   @r2@
> -identifier fn =~ "^__cpuhp_setup_state(_cpuslocked)?$";
> +identifier fn =~ "^__cpuhp_setup_state\(_cpuslocked\)?$";
>   expression state, label, invoke, startup, teardown, multi;
>   position p;
>   @@
> 
> 
> With this fix, I got 19 mismatches flagged. So, I applied my cpuhp state rename
> patch series [1] on top, and re-ran the coccinelle scripts to see what was left
> out, and the following mismatches were reported:
> 
> 
> ./arch/arm/common/bL_switcher.c:779:7-32: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "arm/bl:predown" (expected suffix (':online',))
> ./drivers/hwtracing/coresight/coresight-core.c:2041:7-32: WARNING: cpuhp state CPUHP_AP_ARM_CORESIGHT_ONLINE uses name "arm/coresight-core:offline" (expected suffix (':online',))
> ./kernel/time/tick-sched.c:692:7-32: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "kernel/nohz:predown" (expected suffix (':online',))
> 
> 
> Of these, I think the coresight one is a false-positive. That subsystem only
> registers a teardown callback, and therefore the :offline suffix is actually
> appropriate. For the other two related to predown, we can probably rename those
> callsites, but I'm not sure if they were named as predown intentionally to
> suggest the CPU down-prepare phase (which is a remnant of the earlier design of
> CPU hotplug phases).

Agreed, I will update and send v2 for the :offline.

> 
> [1]. https://lore.kernel.org/all/20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu/
> 
> Regards,
> Srivatsa
> 
>> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
>> ---
>>   scripts/coccinelle/api/cpuhp_state_name.cocci | 113 ++++++++++++++++++
>>   1 file changed, 113 insertions(+)
>>   create mode 100644 scripts/coccinelle/api/cpuhp_state_name.cocci
>>
>> diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci b/scripts/coccinelle/api/cpuhp_state_name.cocci
>> new file mode 100644
>> index 000000000000..26c2bd3f16ee
>> --- /dev/null
>> +++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
>> @@ -0,0 +1,113 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/// Check that CPU hotplug state names match their cpuhp_state phase.
>> +//
>> +// Confidence: Medium
>> +// Options: --no-includes --include-headers
>> +
>> +virtual report
>> +
>> +@r1@
>> +identifier fn =~ "^cpuhp_setup_state(_nocalls)?(_cpuslocked|_multi)?$";
>> +expression state, label, startup, teardown;
>> +position p;
>> +@@
>> +fn@p(state, label, startup, teardown)
>> +
>> +@r2@
>> +identifier fn =~ "^__cpuhp_setup_state(_cpuslocked)?$";
>> +expression state, label, invoke, startup, teardown, multi;
>> +position p;
>> +@@
>> +fn@p(state, label, invoke, startup, teardown, multi)
>> +
>> +@script:python depends on report@
>> +state << r1.state;
>> +label << r1.label;
>> +startup << r1.startup;
>> +teardown << r1.teardown;
>> +p << r1.p;
>> +@@
>> +PHASE_SUFFIXES = (
>> +    ":prepare",
>> +    ":dead",
>> +    ":starting",
>> +    ":dying",
>> +    ":online",
>> +    ":offline",
>> +    ":predown",
>> +)
>> +
>> +s = state.strip()
>> +n = label.strip()
>> +if n.startswith('"') and n.endswith('"'):
>> +    n = n[1:-1]
>> +    expected = None
>> +    if s.endswith(("_PREPARE", "_PREP")):
>> +        expected = (":prepare",)
>> +    elif s == "CPUHP_BP_PREPARE_DYN":
>> +        su = startup.strip()
>> +        td = teardown.strip()
>> +        if su == "NULL" and td != "NULL":
>> +            expected = (":dead",)
>> +        elif su != "NULL":
>> +            expected = (":prepare",)
>> +        else:
>> +            expected = (":prepare", ":dead")
>> +    elif s.endswith("_DEAD"):
>> +        expected = (":dead",)
>> +    elif s.endswith("_STARTING"):
>> +        expected = (":starting",)
>> +    elif s.endswith("_DYING"):
>> +        expected = (":dying",)
>> +    elif s.endswith("_ONLINE") or s == "CPUHP_AP_ONLINE_DYN":
>> +        expected = (":online",)
>> +
>> +    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
>> +        coccilib.report.print_report(p[0],
>> +            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")
>> +
>> +@script:python depends on report@
>> +state << r2.state;
>> +label << r2.label;
>> +startup << r2.startup;
>> +teardown << r2.teardown;
>> +p << r2.p;
>> +@@
>> +PHASE_SUFFIXES = (
>> +    ":prepare",
>> +    ":dead",
>> +    ":starting",
>> +    ":dying",
>> +    ":online",
>> +    ":offline",
>> +    ":predown",
>> +)
>> +
>> +s = state.strip()
>> +n = label.strip()
>> +if n.startswith('"') and n.endswith('"'):
>> +    n = n[1:-1]
>> +    expected = None
>> +    if s.endswith(("_PREPARE", "_PREP")):
>> +        expected = (":prepare",)
>> +    elif s == "CPUHP_BP_PREPARE_DYN":
>> +        su = startup.strip()
>> +        td = teardown.strip()
>> +        if su == "NULL" and td != "NULL":
>> +            expected = (":dead",)
>> +        elif su != "NULL":
>> +            expected = (":prepare",)
>> +        else:
>> +            expected = (":prepare", ":dead")
>> +    elif s.endswith("_DEAD"):
>> +        expected = (":dead",)
>> +    elif s.endswith("_STARTING"):
>> +        expected = (":starting",)
>> +    elif s.endswith("_DYING"):
>> +        expected = (":dying",)
>> +    elif s.endswith("_ONLINE") or s == "CPUHP_AP_ONLINE_DYN":
>> +        expected = (":online",)
>> +
>> +    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
>> +        coccilib.report.print_report(p[0],
>> +            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")
>> -- 
>> 2.49.0
>>

