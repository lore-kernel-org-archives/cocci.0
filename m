Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36120606A32F
	for <cocci@archiver.kernel.org>; Fri, 18 Dec 2026 17:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=IkEzSWIX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:in-reply-to:message-id:references:
   mime-version:subject:reply-to:sender:list-id:list-help:
   list-subscribe:list-unsubscribe:list-post:list-owner:
   list-archive;
  bh=B/b2xyRff93THOWh11lzK0Hweh86FJdsQJrKH7z/314=;
  b=IkEzSWIXvFL8ut3sZqyDUVbo9dLUp+Q+CMrZ5DC9TpHl6Tv8fFMum2GR
   OFxClRPaZ96CzJ7GInVcJRxrsnsscGANqButZmDnxrzfX8AiCOArh40T7
   5+BsdfYXKdbhgQH64bf4hRnEXOCLIbTmM39RbgVSw5sTMHlB6jV76IpdA
   c=;
X-CSE-ConnectionGUID: BECnz1eASZeqO3GWwGGB3w==
X-CSE-MsgGUID: YHXRWGRLR9mzhmyuH2Y7qw==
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
X-IronPort-AV: E=Sophos;i="6.29,113,1794870000"; 
   d="scan'208";a="311259481"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 18 Dec 2026 18:11:24 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id 7C0B682B1B; Fri, 18 Dec 2026 18:11:24 +0100 (CET)
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id DF47682AF4
	for <cocci@sympa.inria.fr>; Fri, 18 Dec 2026 18:11:20 +0100 (CET)
X-CSE-ConnectionGUID: 2Xkv+UhgQsGTREDZadRGdA==
X-CSE-MsgGUID: fIXNuZ+nTHy2zbJLz7+o2g==
X-IronPort-AV: E=Sophos;i="6.29,113,1794870000"; 
   d="scan'208";a="166098719"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 18:11:20 +0100
Date: Fri, 18 Dec 2026 18:11:20 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr, 
    srivatsa@csail.mit.edu, tglx@kernel.org, peterz@infradead.org
In-Reply-To: <20261207092913.538214-1-ptsm@linux.microsoft.com>
Message-ID: <7aa59762-8c93-a025-d313-54a3a03eb5e1@inria.fr>
References: <20261207092913.538214-1-ptsm@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Subject: Re: [cocci] [PATCH] scripts/coccinelle: add check for cpuhp state
 name suffixes
Reply-To: Julia Lawall <julia.lawall@inria.fr>
X-Loop: cocci@inria.fr
X-Sequence: 3846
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/tbLStr_hhbNNtq97olv7qQ>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I didn't really find a better way to do this, because there are a lot of
different argument permutations, and a lot of matching that requires
regular expressions, which can be slow.

I did try just checking for : in the string rather than a particular
collection of tags.  That gives some more results that may be worth
considering:

./arch/x86/kernel/cpu/common.c:431:1-18: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "x86/lass:enable" (expected suffix (':online',))
./arch/x86/kernel/cpu/resctrl/core.c:1140:9-26: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "x86/resctrl/cat:online:" (expected suffix (':online',))
./arch/x86/kernel/kvmclock.c:328:5-22: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name "kvmclock:setup_percpu" (expected suffix (':prepare',))
./drivers/clocksource/ingenic-timer.c:336:7-24: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "Ingenic XBurst: online" (expected suffix (':online',))
./drivers/cpuidle/cpuidle-pseries.c:473:10-35: WARNING: cpuhp state CPUHP_CPUIDLE_DEAD uses name "cpuidle/pseries:DEAD" (expected suffix (':dead',))
./drivers/iommu/irq_remapping.c:157:1-18: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "dmar:enable_fault_handling" (expected suffix (':online',))
./drivers/irqchip/irq-gic-v3.c:1409:1-26: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name "irqchip/arm/gicv3:checkrdist" (expected suffix (':prepare',))
./drivers/tee/optee/smc_abi.c:1641:13-30: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "optee:probe" (expected suffix (':online',))
./kernel/fork.c:890:1-18: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name "fork:vm_stack_cache" (expected suffix (':dead',))
./kernel/scs.c:110:1-18: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name "scs:scs_cache" (expected suffix (':dead',))

julia
