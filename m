Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E52D0606A31A
	for <cocci@archiver.kernel.org>; Tue, 22 Dec 2026 13:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=LHP7hvlT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:in-reply-to:message-id:references:
   mime-version:subject:reply-to:sender:list-id:list-help:
   list-subscribe:list-unsubscribe:list-post:list-owner:
   list-archive;
  bh=gF3IrhiXyYnJFniv0QMbAHOvF8p1FrypsDAJ9+yOTRk=;
  b=LHP7hvlTHZVjzGdQr/N4q0oy9A28AYdRUhuUpmXgND+zmNK/ekpDw6cz
   PXoaI9dqV8t8zzjp/cgJQZ3KZubJK87+Mk0y9pO0TP6AIcAYLrWf4Bvh+
   JFfDTXAJvpCl/JgLlyqXmZu9Z1FD9pPrS6ipAlU1B77UEPxRTNBNmNaNB
   U=;
X-CSE-ConnectionGUID: t+n2GlaxQw+qmB39lDCLZA==
X-CSE-MsgGUID: cmjSSTy8SGSRRVCFkHd5pg==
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
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="311630431"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 22 Dec 2026 14:56:18 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id DE41D82231; Tue, 22 Dec 2026 14:56:17 +0100 (CET)
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 3B749806CF
	for <cocci@sympa.inria.fr>; Tue, 22 Dec 2026 14:56:15 +0100 (CET)
X-CSE-ConnectionGUID: tDmlKjSXTN+dkzsl4zanYQ==
X-CSE-MsgGUID: TpyepVCvReWppOtAqN7rLQ==
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="311630416"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 14:56:15 +0100
Date: Tue, 22 Dec 2026 14:56:15 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr, 
    srivatsa@csail.mit.edu, tglx@kernel.org, peterz@infradead.org
In-Reply-To: <467038e7-ab50-435f-b370-37e82b1ab012@linux.microsoft.com>
Message-ID: <18880e7-1cd6-f93d-99f-794b994d6ebe@inria.fr>
References: <20261207092913.538214-1-ptsm@linux.microsoft.com> <7aa59762-8c93-a025-d313-54a3a03eb5e1@inria.fr> <467038e7-ab50-435f-b370-37e82b1ab012@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Subject: Re: [cocci] [PATCH] scripts/coccinelle: add check for cpuhp state
 name suffixes
Reply-To: Julia Lawall <julia.lawall@inria.fr>
X-Loop: cocci@inria.fr
X-Sequence: 3847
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/2F2QqvIQ1HvKsBDNOMgT7g>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Tue, 22 Dec 2026, Prasanna Kumar T S M wrote:

>
> On 18-12-2026 22:41, Julia Lawall wrote:
> > Hello,
> >
> > I didn't really find a better way to do this, because there are a lot of
> > different argument permutations, and a lot of matching that requires
> > regular expressions, which can be slow.> I did try just checking for : in
> > the string rather than a particular
> > collection of tags.  That gives some more results that may be worth
> > considering:
> >
> > ./arch/x86/kernel/cpu/common.c:431:1-18: WARNING: cpuhp state
> > CPUHP_AP_ONLINE_DYN uses name "x86/lass:enable" (expected suffix
> > (':online',))
> > ./arch/x86/kernel/cpu/resctrl/core.c:1140:9-26: WARNING: cpuhp state
> > CPUHP_AP_ONLINE_DYN uses name "x86/resctrl/cat:online:" (expected suffix
> > (':online',))
> > ./arch/x86/kernel/kvmclock.c:328:5-22: WARNING: cpuhp state
> > CPUHP_BP_PREPARE_DYN uses name "kvmclock:setup_percpu" (expected suffix
> > (':prepare',))
> > ./drivers/clocksource/ingenic-timer.c:336:7-24: WARNING: cpuhp state
> > CPUHP_AP_ONLINE_DYN uses name "Ingenic XBurst: online" (expected suffix
> > (':online',))
> > ./drivers/cpuidle/cpuidle-pseries.c:473:10-35: WARNING: cpuhp state
> > CPUHP_CPUIDLE_DEAD uses name "cpuidle/pseries:DEAD" (expected suffix
> > (':dead',))
> > ./drivers/iommu/irq_remapping.c:157:1-18: WARNING: cpuhp state
> > CPUHP_AP_ONLINE_DYN uses name "dmar:enable_fault_handling" (expected suffix
> > (':online',))
> > ./drivers/irqchip/irq-gic-v3.c:1409:1-26: WARNING: cpuhp state
> > CPUHP_BP_PREPARE_DYN uses name "irqchip/arm/gicv3:checkrdist" (expected
> > suffix (':prepare',))
> > ./drivers/tee/optee/smc_abi.c:1641:13-30: WARNING: cpuhp state
> > CPUHP_AP_ONLINE_DYN uses name "optee:probe" (expected suffix (':online',))
> > ./kernel/fork.c:890:1-18: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses
> > name "fork:vm_stack_cache" (expected suffix (':dead',))
> > ./kernel/scs.c:110:1-18: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name
> > "scs:scs_cache" (expected suffix (':dead',))
>
> Some of these like scs:scs_cache, fork:vm_stack_cache are left out as I
> thought they were named intentionally.
>
> Flagging ":DEAD", ": online", ":online:" are false positives I think.
>
> My 'make' specified ARCH=arm64 so I think files under arch/x86 were not
> analyzed by the script.
>
> Using regular expression is slow as Nicolas pointed out. v2 doesn't use
> regular expression and it is close to 60x faster.

I also didn't use a regular expression.  I just cut the string at a :.  I
don't know python at all though, so I just wrote it with OCaml.

But if you think that your versions finds everything that is useful to
find, then I can apply your patch.

julia
