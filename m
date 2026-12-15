Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486AE606A31F
	for <cocci@archiver.kernel.org>; Tue, 15 Dec 2026 07:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=MVLTyXyQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:in-reply-to:message-id:references:
   mime-version:subject:reply-to:sender:list-id:list-help:
   list-subscribe:list-unsubscribe:list-post:list-owner:
   list-archive;
  bh=m0pTSS5X9ap/hQoEwJJPLZoyTTqUjHxDDdcLvw8dhs4=;
  b=MVLTyXyQemmvkFGbprclyfbCx2FRexdXURrvkZXQZZAYUFs/MqiIc/FC
   2o2spgGU1V5fruljY0+IRMwTkoJihcLiz/rj2G9IrVizKK/9xGY+YiSHf
   Vzmepq6CMyjnZMJAaNmira3iMr5bxDd5Pb5g6IrGSr+753o5/yWG0I0Fk
   s=;
X-CSE-ConnectionGUID: 2IUruMFTQdiNo48Un7O9Vw==
X-CSE-MsgGUID: CED/BeImSTmbjbmPBwm0Kw==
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
   d="scan'208";a="310517927"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 15 Dec 2026 08:24:29 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id 727F681688; Tue, 15 Dec 2026 08:24:29 +0100 (CET)
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 9F594812A3
	for <cocci@sympa.inria.fr>; Tue, 15 Dec 2026 08:24:26 +0100 (CET)
X-CSE-ConnectionGUID: hGu2JDFSQu25iXiMhI485g==
X-CSE-MsgGUID: DrT/le7QR1ufZKcMsW908w==
X-IronPort-AV: E=Sophos;i="6.29,103,1794870000"; 
   d="scan'208";a="165691506"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 08:24:26 +0100
Date: Tue, 15 Dec 2026 08:24:26 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr, 
    srivatsa@csail.mit.edu, tglx@kernel.org, peterz@infraded.org
In-Reply-To: <20261215071648.2139421-1-ptsm@linux.microsoft.com>
Message-ID: <b57bd4ae-79c9-a468-9d73-7ce4bf4f1228@inria.fr>
References: <20261215071648.2139421-1-ptsm@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Subject: Re: [cocci] [PATCH v2] scripts/coccinelle: add check for cpuhp
 state name suffixes
Reply-To: Julia Lawall <julia.lawall@inria.fr>
X-Loop: cocci@inria.fr
X-Sequence: 3842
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/oD_-2LAoncZPjTSuo6C0-g>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Mon, 14 Dec 2026, Prasanna Kumar T S M wrote:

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
> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> ---
> Changes in v2:
> 1. Expanded the function names instead of using regexp. With this
> change, the script completes in ~14 seconds while v1 took ~13 minutes in
> my setup.
> 2. Suffix ":offline" is also accepted when teardown callback is
> available and startup is not available.
>
>  scripts/coccinelle/api/cpuhp_state_name.cocci | 78 +++++++++++++++++++
>  1 file changed, 78 insertions(+)
>  create mode 100644 scripts/coccinelle/api/cpuhp_state_name.cocci
>
> diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci b/scripts/coccinelle/api/cpuhp_state_name.cocci
> new file mode 100644
> index 000000000000..82d6d4c614d7
> --- /dev/null
> +++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
> @@ -0,0 +1,78 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/// Check that CPU hotplug state names match their cpuhp_state phase.
> +//
> +// Confidence: Medium
> +// Options: --no-includes
> +
> +virtual report
> +
> +@r@
> +expression state, label, invoke, startup, teardown, multi;
> +position p;
> +@@
> +(
> +  cpuhp_setup_state@p(state, label, startup, teardown)
> +|
> +  cpuhp_setup_state_cpuslocked@p(state, label, startup, teardown)
> +|
> +  cpuhp_setup_state_nocalls@p(state, label, startup, teardown)
> +|
> +  cpuhp_setup_state_nocalls_cpuslocked@p(state, label, startup, teardown)
> +|
> +  cpuhp_setup_state_multi@p(state, label, startup, teardown)
> +|
> +  __cpuhp_setup_state@p(state, label, invoke, startup, teardown, multi)
> +|
> +  __cpuhp_setup_state_cpuslocked@p(state, label, invoke, startup, teardown, multi)
> +)
> +
> +@script:python depends on report@
> +state << r.state;
> +label << r.label;
> +startup << r.startup;
> +teardown << r.teardown;
> +p << r.p;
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
> +        su = startup.strip()
> +        td = teardown.strip()
> +        if su == "NULL" and td != "NULL":
> +            expected = (":offline", ":online")
> +        else:
> +            expected = (":online",)
> +
> +    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
> +        coccilib.report.print_report(p[0],
> +            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")

Hello,

What is all of the python code doing?  In particular, I wonder why you
need to use python to check for NULL.  And can't you use regexps in the
matching rule to take care of the various endswiths, etc?

Maybe you could provide some examples that illustrate what you are trying
to match and what are the tricky cases?

thanks,
julia
