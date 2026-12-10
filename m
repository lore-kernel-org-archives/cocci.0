Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D43C606A31A
	for <cocci@archiver.kernel.org>; Thu, 10 Dec 2026 08:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=G47IbBZH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:message-id:references:mime-version:
   in-reply-to:subject:reply-to:sender:list-id:list-help:
   list-subscribe:list-unsubscribe:list-post:list-owner:
   list-archive;
  bh=j0L8bgP7AKRsfxbtNdFTyyJ5TdPvO07dJthCTZrl5iI=;
  b=G47IbBZHMlyX9XF8nomPEKhlDe6psnyIO/yh5+OHmYOMX8wlVMqqMFoV
   lee/J6yM7dj6i+/738ne1CRx8nlzFjgrTvU/D3ZagJQRLxZ1lb6TBW+gA
   VK/VQ2/YmzP3iDKBKUwcnq1QwERhlSWHmOTQbkU9UAhG/LJxHLBu82sxr
   o=;
X-CSE-ConnectionGUID: ZfoG2jOXSsGzXYY+pZA3Xw==
X-CSE-MsgGUID: Bl3pvIDSRVSPi7hj8HXodw==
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
X-IronPort-AV: E=Sophos;i="6.29,89,1794870000"; 
   d="scan'208";a="309813437"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 10 Dec 2026 09:53:22 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id D29FB822FA; Thu, 10 Dec 2026 09:53:21 +0100 (CET)
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id EE2E7815E4
	for <cocci@sympa.inria.fr>; Thu, 10 Dec 2026 09:47:59 +0100 (CET)
X-CSE-ConnectionGUID: IHRpl43OTdOg0H2eMjJNMQ==
X-CSE-MsgGUID: vaB+qkPbTpmTR6quuhUZjQ==
IronPort-SDR: 6b1a673f_RCGOtGRZyjSQQtFKFOe42U+C1kgC7bAGn9u2MhI/3Dcbl6n
 FC5uM472bv5LTEJGgGboH3xeiXODQ+nl5uh/N5w==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0HAAQCPZhprhU4CHoBaglmCQYELYTMEC0mULYIhA54pg?=
 =?us-ascii?q?XwCBgkBAwENRAsCBAEBAQIEhH4CjiUCHgcBBDAJDgECBAMCAwEBAQEBAQEBA?=
 =?us-ascii?q?QEBCwEBAQQBAQECAQECBAMBAQEBAhABAQEBQEmGTw2ME4EsgSYBAQEBAQEBA?=
 =?us-ascii?q?QEBAQEBAQEBAQEXAg0HdgEBAQECAToGAQEuCQEECwsYHBIQRgYLCIMCAYIiA?=
 =?us-ascii?q?QYkJwMRuWF4gTSBAYIMAQEG3B8JgXUDAwYUAYE4iGIBhWKDNoFjJxUGgg2BF?=
 =?us-ascii?q?TWCdz6LCYImgQyBco46igNSeBwDWSwBVRMXCwcFgSVDA4EGI0sFLR16KTsPC?=
 =?us-ascii?q?BEeWBsGBRIgKkBDW4ESgQNbgSsMGl0BAh9ELRWBdgKCUIEjXQIBRkEOB0VTC?=
 =?us-ascii?q?SVDEkckIggSCQETGiwKgRo1PAkmPxUMWwwLGgUaRwgCCwIMcigREBMdHCQvB?=
 =?us-ascii?q?RcmPBsHgQwnHRsXDgIoBhUhC4ELGgUHbQcVbTwBNxUZgQKVYoMgAYENBiZGS?=
 =?us-ascii?q?hBzllSNGYIeoRQHA4QjjCaVVTOEBI0UhlKPOINRmQiMEYF6lh6FIoFoOoFcc?=
 =?us-ascii?q?hODIlADGQ+OO4RThCnJJz01AgE6AgcCBw4DC4VGjFaBTgEB?=
IronPort-PHdr: A9a23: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
IronPort-Data: A9a23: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
IronPort-HdrOrdr: A9a23:HNVCwavsEjCJ7rgw/jJihX4A7skDe9V00zEX/kB9WHVpmwKj+f
 xGuM5rsSMc6QxhPU3I/OrqBEDuex7hHPJOjbX5eI3SOzUO21HYTr2Kj7GD/9SIIUSXnNK1l5
 0QEJSWY+eQMbEVt6nH3DU=
X-Talos-CUID: 9a23:sjn+yGP3iWJCJ+5DeQld7EpIQecZflrSlFeKLmq6K0BMcejA
X-Talos-MUID: =?us-ascii?q?9a23=3AUef/UgzMPv9LseORcoFLJaCytI+aqLqnIgMUkq0?=
 =?us-ascii?q?Mh9GBCRYuIiqAjAmFQLZyfw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,89,1794870000"; 
   d="scan'208";a="309812329"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDG92oYTBXOvGedzxrIDvbtRZmDmhnjLddCPKM?=
 =?us-ascii?q?jkrDYQ2J3pyncsmkRQO2jh6p6JV3n04rQedhrZ9s4GSaz21La06VyUYB?=
 =?us-ascii?q?xIsZ3hIUR/YEMn+WmrvxX7hxIeS0iqF89fKB7UoATVbHMG21D0aCULq2?=
 =?us-ascii?q?s15aHIi/HmtUi/D6wUOvgQKQ=3D=3D?=
Received: from outgoing2021.csail.mit.edu ([128.30.2.78])
  by mail2-smtp-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 09:47:59 +0100
Received: from [167.220.238.85] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xbZog-00FP1T-4E;
	Thu, 10 Dec 2026 03:47:54 -0500
Date: Thu, 10 Dec 2026 14:17:45 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr,
	Julia.Lawall@inria.fr, tglx@kernel.org, peterz@infradead.org
Message-ID: <axpnMVvGE_n6NGlV@csail.mit.edu>
References: <20261207092913.538214-1-ptsm@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207092913.538214-1-ptsm@linux.microsoft.com>
X-Validation-by: julia.lawall@inria.fr
Subject: Re: [cocci] [PATCH] scripts/coccinelle: add check for cpuhp state
 name suffixes
Reply-To: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
X-Loop: cocci@inria.fr
X-Sequence: 3838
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/K2BAD49HqMNLfj_fQK90gw>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Prasanna,

On Mon, Dec 07, 2026 at 01:29:13AM -0800, Prasanna Kumar T S M wrote:
> CPU hotplug state names passed to cpuhp_setup_state*() are exposed via
> /sys/devices/system/cpu/hotplug/states. Several callers pass phase
> suffixes that do not match the cpuhp_state phase they register under.
> 
> Add a Coccinelle report-mode script to flag mismatches between the
> registered enum cpuhp_state and the state name suffix.
> 
> There are several cpuhp_setup_state*() callers intentionally use
> descriptive names (such as scs:scs_cache or x86/splitlock) without a
> :<phase> suffix. Flagging every name that lacks a phase suffix produces
> false-positive noise in make coccicheck. So restrict the check to names
> that end with a known phase suffix that conflicts with the registered
> cpuhp_state.
> 

Can you please share what was the output from running this script on mainline?
In my setup, it didn't flag anything:

$ make coccicheck MODE=report COCCI=scripts/coccinelle/api/cpuhp_state_name.cocci J=8

Please check for false positives in the output before submitting a patch.
When using "patch" mode, carefully review the patch before submitting it.

You have not explicitly specified the debug file to use.
Using default "/dev/null" as debug file.
Debug logs will be printed to stdout.
You can specify the debug file with "make coccicheck DEBUG_FILE=<debug_file>"

/usr/bin/spatch -D report --no-show-diff --very-quiet --cocci-file
scripts/coccinelle/api/cpuhp_state_name.cocci --no-includes --include-headers
--dir . -I ./arch/x86/include -I ./arch/x86/include/generated -I ./include -I
./include -I ./arch/x86/include/uapi -I ./arch/x86/include/generated/uapi -I
./include/uapi -I ./include/generated/uapi --include
./include/linux/compiler-version.h --include ./include/linux/kconfig.h --jobs 8
--chunksize 1
$

Then I made the following fix on top of your patch, and that ended up showing
results:


diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci b/scripts/coccinelle/api/cpuhp_state_name.cocci
index 26c2bd3f16ee..182ce79cdc02 100644
--- a/scripts/coccinelle/api/cpuhp_state_name.cocci
+++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
@@ -7,14 +7,14 @@
 virtual report
 
 @r1@
-identifier fn =~ "^cpuhp_setup_state(_nocalls)?(_cpuslocked|_multi)?$";
+identifier fn =~ "^cpuhp_setup_state\(_nocalls\)?\(_cpuslocked\|_multi\)?$";
 expression state, label, startup, teardown;
 position p;
 @@
 fn@p(state, label, startup, teardown)
 
 @r2@
-identifier fn =~ "^__cpuhp_setup_state(_cpuslocked)?$";
+identifier fn =~ "^__cpuhp_setup_state\(_cpuslocked\)?$";
 expression state, label, invoke, startup, teardown, multi;
 position p;
 @@


With this fix, I got 19 mismatches flagged. So, I applied my cpuhp state rename
patch series [1] on top, and re-ran the coccinelle scripts to see what was left
out, and the following mismatches were reported:


./arch/arm/common/bL_switcher.c:779:7-32: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "arm/bl:predown" (expected suffix (':online',))
./drivers/hwtracing/coresight/coresight-core.c:2041:7-32: WARNING: cpuhp state CPUHP_AP_ARM_CORESIGHT_ONLINE uses name "arm/coresight-core:offline" (expected suffix (':online',))
./kernel/time/tick-sched.c:692:7-32: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "kernel/nohz:predown" (expected suffix (':online',))


Of these, I think the coresight one is a false-positive. That subsystem only
registers a teardown callback, and therefore the :offline suffix is actually
appropriate. For the other two related to predown, we can probably rename those
callsites, but I'm not sure if they were named as predown intentionally to
suggest the CPU down-prepare phase (which is a remnant of the earlier design of
CPU hotplug phases).

[1]. https://lore.kernel.org/all/20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu/

Regards,
Srivatsa

> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> ---
>  scripts/coccinelle/api/cpuhp_state_name.cocci | 113 ++++++++++++++++++
>  1 file changed, 113 insertions(+)
>  create mode 100644 scripts/coccinelle/api/cpuhp_state_name.cocci
> 
> diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci b/scripts/coccinelle/api/cpuhp_state_name.cocci
> new file mode 100644
> index 000000000000..26c2bd3f16ee
> --- /dev/null
> +++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
> @@ -0,0 +1,113 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/// Check that CPU hotplug state names match their cpuhp_state phase.
> +//
> +// Confidence: Medium
> +// Options: --no-includes --include-headers
> +
> +virtual report
> +
> +@r1@
> +identifier fn =~ "^cpuhp_setup_state(_nocalls)?(_cpuslocked|_multi)?$";
> +expression state, label, startup, teardown;
> +position p;
> +@@
> +fn@p(state, label, startup, teardown)
> +
> +@r2@
> +identifier fn =~ "^__cpuhp_setup_state(_cpuslocked)?$";
> +expression state, label, invoke, startup, teardown, multi;
> +position p;
> +@@
> +fn@p(state, label, invoke, startup, teardown, multi)
> +
> +@script:python depends on report@
> +state << r1.state;
> +label << r1.label;
> +startup << r1.startup;
> +teardown << r1.teardown;
> +p << r1.p;
> +@@
> +PHASE_SUFFIXES = (
> +    ":prepare",
> +    ":dead",
> +    ":starting",
> +    ":dying",
> +    ":online",
> +    ":offline",
> +    ":predown",
> +)
> +
> +s = state.strip()
> +n = label.strip()
> +if n.startswith('"') and n.endswith('"'):
> +    n = n[1:-1]
> +    expected = None
> +    if s.endswith(("_PREPARE", "_PREP")):
> +        expected = (":prepare",)
> +    elif s == "CPUHP_BP_PREPARE_DYN":
> +        su = startup.strip()
> +        td = teardown.strip()
> +        if su == "NULL" and td != "NULL":
> +            expected = (":dead",)
> +        elif su != "NULL":
> +            expected = (":prepare",)
> +        else:
> +            expected = (":prepare", ":dead")
> +    elif s.endswith("_DEAD"):
> +        expected = (":dead",)
> +    elif s.endswith("_STARTING"):
> +        expected = (":starting",)
> +    elif s.endswith("_DYING"):
> +        expected = (":dying",)
> +    elif s.endswith("_ONLINE") or s == "CPUHP_AP_ONLINE_DYN":
> +        expected = (":online",)
> +
> +    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
> +        coccilib.report.print_report(p[0],
> +            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")
> +
> +@script:python depends on report@
> +state << r2.state;
> +label << r2.label;
> +startup << r2.startup;
> +teardown << r2.teardown;
> +p << r2.p;
> +@@
> +PHASE_SUFFIXES = (
> +    ":prepare",
> +    ":dead",
> +    ":starting",
> +    ":dying",
> +    ":online",
> +    ":offline",
> +    ":predown",
> +)
> +
> +s = state.strip()
> +n = label.strip()
> +if n.startswith('"') and n.endswith('"'):
> +    n = n[1:-1]
> +    expected = None
> +    if s.endswith(("_PREPARE", "_PREP")):
> +        expected = (":prepare",)
> +    elif s == "CPUHP_BP_PREPARE_DYN":
> +        su = startup.strip()
> +        td = teardown.strip()
> +        if su == "NULL" and td != "NULL":
> +            expected = (":dead",)
> +        elif su != "NULL":
> +            expected = (":prepare",)
> +        else:
> +            expected = (":prepare", ":dead")
> +    elif s.endswith("_DEAD"):
> +        expected = (":dead",)
> +    elif s.endswith("_STARTING"):
> +        expected = (":starting",)
> +    elif s.endswith("_DYING"):
> +        expected = (":dying",)
> +    elif s.endswith("_ONLINE") or s == "CPUHP_AP_ONLINE_DYN":
> +        expected = (":online",)
> +
> +    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
> +        coccilib.report.print_report(p[0],
> +            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")
> -- 
> 2.49.0
> 
