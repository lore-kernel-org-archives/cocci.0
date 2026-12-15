Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A5B606A32E
	for <cocci@archiver.kernel.org>; Tue, 15 Dec 2026 07:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=QqwitnPB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:message-id:references:mime-version:
   in-reply-to:subject:reply-to:sender:list-id:list-help:
   list-subscribe:list-unsubscribe:list-post:list-owner:
   list-archive;
  bh=K2MnCXV9+STovmINNFJjdax9prbQA6hs1/Roft5AMIs=;
  b=QqwitnPBtHE06hp8TF4cgzrXk4GAQaw6HyTZlcxneuBa3nltbk8i2F1Z
   pgRv2uPucBfGvMzqFCHxV06xBRswnemIpQvSMlHGWIKUox7DxwSp9lU90
   bElPhaU5vyyDjkAXOWMGIy96i+p2oUztvw00jcFfsOptdZGVb6CbVzKOz
   8=;
X-CSE-ConnectionGUID: T1+aEHA9QTm5a1ia7C0qPg==
X-CSE-MsgGUID: aO7WNzY3StupNUdu73ygIg==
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
   d="scan'208";a="310516339"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 15 Dec 2026 08:12:49 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id F0B688165F; Tue, 15 Dec 2026 08:12:48 +0100 (CET)
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 88988813AF
	for <cocci@sympa.inria.fr>; Tue, 15 Dec 2026 07:47:56 +0100 (CET)
X-CSE-ConnectionGUID: ikIGze5BQqGOvGou85TzbQ==
X-CSE-MsgGUID: OdLfsIVvS7uIS/LHIHbCAQ==
IronPort-SDR: 6b20e29c_TTBLWVdidn7MKIFa1N3ZgGS5NqOrLa3iBQ1dWS02/hJfkb0
 LW/vgdo6MAPxN588pLQGzyDanfnsx0sdM/3Z3ug==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0HBAgBV4SBrhU4CHoBahHEpgWwzBAtJlC2CBB0DoCUCB?=
 =?us-ascii?q?gkBAwENTwIEAQEBAgSEfgKOJQIeBwEENBMBAgQDAgMBAQEBAQEBAQEBAQsBA?=
 =?us-ascii?q?QEEAQEBAgEBAgQDAQEBAQIQAQEBAUBJhk8NjBOBLIEmAQEBAQEBAQEBAQEBA?=
 =?us-ascii?q?QEBAQEBFwIUdgEBAQECAToGAQE3AQQLCxgcEhBGBguCMliCIwEGJCcDu2N4g?=
 =?us-ascii?q?TSBAYIMAQEG3B8JgXgJFAGBOIhiAYVihRknFQaCDYEVNYJ3PoQfhmqCJnoSg?=
 =?us-ascii?q?XJjhTKIIoohUngcA1ksAVUTFwsHBYElQwOBBiNLBS0deik7DwgRHlgbBgUSI?=
 =?us-ascii?q?CpAQ1uBEoEDW4ErDBpdAQIfRC0VgXUCglCBI10CAUZBDgdFUwklQxJHJCIIE?=
 =?us-ascii?q?gkBExosCoEaNTwJJj8VDFsMCxoFGkcIAgsCDHIoERATHRwkLwUXJjwbB4EMJ?=
 =?us-ascii?q?xwbFw4CKAYVIQuBCRoFB20HFycHbTwBNxUZgQKVfYMgVzYGgScPEIESCyEZk?=
 =?us-ascii?q?myQHYIei3uVGQcDhCOhezOEBI0UhlKTCZkIglmhUIUigX8jgVxyEzuCZ1ADG?=
 =?us-ascii?q?Q+OO4RTzRg9NQI7AgcCBw4DC4VGgQOLMCOBTgEB?=
IronPort-PHdr: A9a23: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
 5utszRN1x8xNLYI
IronPort-Data: A9a23:n0RPxaI3J0Pwvi+/FE+RTpElxSXFcZb7ZxGr2PjKsXjdYENS0GYCm
 msbC2iDbK6Oazakfdhwa4S/ph5QsZaGyoJgSwZorCE8RH9jl5b5CIXCJC8cHQvCd5yZFBoPA
 +Y2M4SbcphsFhcwgj/3b9ANeFEljfngqoLUUbCCYmYtA1Q8Ek/NsDo788YhmIlknNOlNA2Ev
 NL2sqX3NUSss9JOGjt8B5mr9lU17ZwehBtC5gZgPKoS4QeH/5UoJMt3yZ+ZfyOQrrZ8RbbSq
 9brlNmR4m7f9hExPdKp+p6TWlEKWLPbIT+VgXNQXaW46jAazsDl+vtT2FI0MC+7uh3R9zxD4
 IwlWa+YEG/FCpbxdNE1D3G0JQkuZPwcoOevzU+X6qR/x2WeG5flLm4H4EseZeX08c4uaY1CG
 GBxxJngoXlvisrvqI9XRNWAiewiL+jELo5CkEh54hbHIvE7Ec3/Ua/zsIowMDcY3qiiHN7Ze
 tYWbjtpY06YOUQJMUweCZZ4mea0wHTzblW0qnrM//pxuDCVlkougNABM/KNEjCObd5Pn1iRu
 nnP12/iCxAectme1XyI/m/EaurnxnqjBdtJTuDinhJsqHqf4mIIKSMIbgSmgML+rm6fe9h0A
 nVBr0LCqoBrqRXwFbERRSaQq3mPtR80QMtVC+R86QeXy6OS7RzxLmwNUTdFbPQ0tco8XzVs1
 1mTntqvCyYHjVGOYXWA6riTrDW9Y3BPdCkJfiYFSU0A4sWlrY0u5v7Scjp9OK+2r/LnFGza+
 imlizYRgKhD0PIZ3ZzuqDgrnAmQSo71ohnZDzg7s0qi8x92Y4+jaNbwswGd5u1JLYLfS1id+
 nUIhqByDdzi77nTzkRho81XRNlFAspp1hWH3jaD+LF6qFyQF4aLJ9w43d2HDB4B3jw4lcDVj
 L/74F4Iv8Q70IqCaKZseIu6C9kxwLT8DpzkUOvIb8ZTfpU5cwHP4CxlZUiX22figSARrE3LA
 r/CKZzEJS9DWcxPkmHsL89DiuBD+8zL7TiILXwN50/8ieLGDJNUIJ9ZWGazghcRt//U/lqOr
 YwCZqNnCXx3CYXDX8UeyqZLRXhiEJTxLcmeRxV/L7bffFhVCys6BuXPwLgsXYVgku4H3q3L5
 3yxEAsQglb2mXSNe03AZ2FBeYHfe891jUs6GigwYneu+XwoOri04IklKpAYQLgA9c5Y98BSc
 cUrQcu6P6lwemz1wAhFNZjZh65+RSuvnjOLbnaEYiBgXptORD7p297Dfyn9/ywKVBuHj9kPn
 pei3Vn1WZAoGhhrPP/LWs2VlnKwonkvt+ZgVGTYItRoWRvN8ao7DwfTn/MIM8U3BhGb/QSj1
 iGSGk0+t8TWho0IrOnymqGPqrm2H9tEHkZ1G3fR6ZC0P3L4+lWP7JBhUuHSWxzgT0LxpbufY
 NtKw8HGMPEomEhAt6x+Ge1JyYM8/97emK9I/D97HXnkb0WZNZ04GyOohfJwj6xqwqNVnSCUW
 UjVo9lTBuivCfPfSVUUIFIoU/SH2fQqgQLt1PUSInjhxSpJ7bGCAFRzPR6NtXRnF4FLErgZm
 MUvhM1HzDaEqEsOEs2HhSVq5WizPiQ+c6E4hKo7Xq7vqCQWk29nX7KNKxXL8KmuaspNOHYEO
 jW7prTPrJUCy1vgc0gcL2ns3+1cj88w4CIQnUcIIl+Yv/bkltsy+g9gzjAsagEM1hlsjuZBG
 lVqE2ZXJqy+2Shiq+YefmKrGiBHXAa4/G6owXQ3tWTpdWuafU2TE38MYsO241E/z2JQWhN57
 YOo4j/pfhiydf6gwxZof1BursLSaOBY9yrAqZiBJNuEFZxrWgjVqPaiSkRQoiS2HP5rolPMo
 NRr2+NCaafbEyo0iI9jAqm40YUgcjy1FFZgc9pAopxQRXr9fQus0wegM0qyI8NBB8Lb+H+CV
 vBBGJh9aASc5g2v8BYgGq8+E51llqUI5f0DWI/RC0wojr+9lgdt4bXsrnXQpWlzWNh/s9cPG
 qWIfRK4L2Ggr391mWjMkcp6BlSFceQ0PA3R4eTk39gKRrQisf5te34cyrGbnWuYGyo58gO2v
 DHsXb73zetjwt9Oh4fpPP1IXSudGIjVVO237x25jNAWSdbxMsv1lhg0r2P/NF98JoohWNVQl
 Jaxu9vzhnL1hqQHaErlv5irPKBmy52TWrJME8TVdXN1owqLaPXO0TAipV+qGMdsq8xMwPWnS
 y+TStqCRfRMV/hznHRqOjVjSTADAKHJX4LcjCKarcXULCMC0AbCfeiVxVWwYU51LiY3aoDDU
 CnqsPOT5/ddnoRGJDkAI9pEW5ZYAlvSaZEKRu3LlwuzLzeX2wuZm77YixAfxynBCSCEHObE8
 Jv1fEXCWyroip7Y7uNyktJUhQIWPkZfkONrX0M6+vxKsR6YIlMCD9wgNcQhNskJvA30jZ32X
 WSYJi9qQyDwRi9NfhjA8czuFFXXTPAHPtDiYCcl5QWIYiOxH5mNG6Zl6jwm2XptZz//16uyH
 LnyIJEr0sSZmfmFhNr/58BXRc9g2+/VwXMO9hqlyZW0CA0XALFM0X19WgdBSEQr1i0LeFrjf
 QAIqaJsGSlXinId1e5rYHdUHFccvS+pwjk1BctK6MiKoJ2VlYWs19WmU9weEdQ/gAAiL6UHR
 HexQmqRpW2axxT/fEfvV80B2cdJNB5AIiR2wGIPi+Hfc2FcJ1nL5/8/oBc=
IronPort-HdrOrdr: A9a23:UcZCGaym2FlHuBkPu67/KrPwIb1zdoMgy1knxilNoNJuHPBws/
 re+MjztCWE7Qr5PUtKpTnuAsS9qB/nmaKdpLNhWotKPzOW2ldATrsD0WKK+VSJcREWtNQttp
 uIGJIeNDSfNzdHsfo=
X-Talos-CUID: 9a23:8TPmMm5Tw5nBVFqfb9ss9U01NdIoL1fk1Vj3PWC/FDY0dK+fcArF
X-Talos-MUID: =?us-ascii?q?9a23=3AOSw0uAwaldoJnt4kaIZmpNw16mGaqIOiLE4WsKs?=
 =?us-ascii?q?YgJaZFBc3Hxe8rD6ca7Zyfw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,102,1794870000"; 
   d="scan'208";a="310513252"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDEBNCj9mIpoFNPGCPc/88uoFxpFkU55k2v5mw?=
 =?us-ascii?q?TyGnuiSxd4jKi8hgtwR9PqnfPCdEER6zsv4Zo+iR3jxk9nPOOz79s/UX?=
 =?us-ascii?q?73WdwK1iXWhGr87i4wQVhgPr/durqoQBjo+ekV7KvmYgGeuoEuxgxgaR?=
 =?us-ascii?q?RO8J4vsl2kqHz4AHU+xyOAfg=3D=3D?=
Received: from outgoing2021.csail.mit.edu ([128.30.2.78])
  by mail2-smtp-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 07:47:55 +0100
Received: from [167.220.238.95] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xdMKE-008QKR-AA;
	Tue, 15 Dec 2026 01:47:50 -0500
Date: Tue, 15 Dec 2026 12:17:44 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr,
	Julia.Lawall@inria.fr, tglx@kernel.org, peterz@infradead.org
Message-ID: <ayDikEIzEtkRq1ER@csail.mit.edu>
References: <20261207092913.538214-1-ptsm@linux.microsoft.com>
 <axpnMVvGE_n6NGlV@csail.mit.edu>
 <a5553fdf-a737-4ea7-a6a9-1a8c029bb329@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a5553fdf-a737-4ea7-a6a9-1a8c029bb329@linux.microsoft.com>
X-Validation-by: julia.lawall@inria.fr
Subject: Re: [cocci] [PATCH] scripts/coccinelle: add check for cpuhp state
 name suffixes
Reply-To: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
X-Loop: cocci@inria.fr
X-Sequence: 3840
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/LoPKBAfs22ZbXfdDbpJ5TA>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:02:57PM +0530, Prasanna Kumar T S M wrote:
> 
> 
> On 10-12-2026 14:17, Srivatsa S. Bhat wrote:
> > Hi Prasanna,
> > 
> > On Mon, Dec 07, 2026 at 01:29:13AM -0800, Prasanna Kumar T S M wrote:
> > > CPU hotplug state names passed to cpuhp_setup_state*() are exposed via
> > > /sys/devices/system/cpu/hotplug/states. Several callers pass phase
> > > suffixes that do not match the cpuhp_state phase they register under.
> > > 
> > > Add a Coccinelle report-mode script to flag mismatches between the
> > > registered enum cpuhp_state and the state name suffix.
> > > 
[...]
> > > 
> > 
> > Can you please share what was the output from running this script on mainline?
> > In my setup, it didn't flag anything:
> > 
> > $ make coccicheck MODE=report COCCI=scripts/coccinelle/api/cpuhp_state_name.cocci J=8
> > 
[...]
> > /usr/bin/spatch -D report --no-show-diff --very-quiet --cocci-file
> > scripts/coccinelle/api/cpuhp_state_name.cocci --no-includes --include-headers
> > --dir . -I ./arch/x86/include -I ./arch/x86/include/generated -I ./include -I
> > ./include -I ./arch/x86/include/uapi -I ./arch/x86/include/generated/uapi -I
> > ./include/uapi -I ./include/generated/uapi --include
> > ./include/linux/compiler-version.h --include ./include/linux/kconfig.h --jobs 8
> > --chunksize 1
> > $
> > 
> 
> I am seeing the below output:
> 
> $ make coccicheck COCCI=scripts/coccinelle/api/cpuhp_state_name.cocci
> MODE=report J=1
> 
[...]
> 
> /usr/bin/spatch -D report --no-show-diff --very-quiet --cocci-file
> scripts/coccinelle/api/cpuhp_state_name.cocci --no-includes --dir . -I
> ./arch/x86/include -I ./arch/x86/include/generated -I ./include -I ./include
> -I ./arch/x86/include/uapi -I ./arch/x86/include/generated/uapi -I
> ./include/uapi -I ./include/generated/uapi --include
> ./include/linux/compiler-version.h --include ./include/linux/kconfig.h
> ./arch/riscv/kernel/cpu.c:224:7-24: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN
> uses name "riscv/cpuinfo:starting" (expected suffix (':online',))
> ./arch/arm/common/bL_switcher.c:779:7-32: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "arm/bl:predown" (expected suffix
> (':online',))
> ./kernel/time/tick-sched.c:698:7-32: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "kernel/nohz:predown" (expected suffix
> (':online',))
> ./lib/debugobjects.c:1581:1-26: WARNING: cpuhp state CPUHP_DEBUG_OBJ_DEAD
> uses name "object:offline" (expected suffix (':dead',))
> ./drivers/tee/optee/smc_abi.c:1156:6-23: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "optee/pcpu-notif:starting" (expected suffix
> (':online',))
> ./drivers/firmware/arm_ffa/driver.c:2051:7-24: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "ffa/pcpu-irq:starting" (expected suffix
> (':online',))
> ./drivers/powercap/dtpm_cpu.c:295:7-24: WARNING: cpuhp state
> CPUHP_AP_DTPM_CPU_DEAD uses name "dtpm_cpu:offline" (expected suffix
> (':dead',))
> ./drivers/soc/xilinx/xlnx_event_manager.c:663:1-18: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "soc/event:starting" (expected suffix
> (':online',))
> ./drivers/leds/trigger/ledtrig-cpu.c:166:7-24: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "leds/trigger:starting" (expected suffix
> (':online',))
> ./drivers/mailbox/zynqmp-ipi-mailbox.c:866:1-18: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "mailbox/sgi:starting" (expected suffix
> (':online',))
> ./drivers/clocksource/timer-nxp-stm.c:470:8-25: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "STM timer:starting" (expected suffix
> (':online',))
> ./drivers/clocksource/timer-rtl-otto.c:288:8-25: WARNING: cpuhp state
> CPUHP_AP_REALTEK_TIMER_STARTING uses name "timer/realtek:online" (expected
> suffix (':starting',))
> ./drivers/clocksource/timer-econet-en751221.c:161:1-18: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "clockevents/econet/timer:starting" (expected
> suffix (':online',))
> ./drivers/clocksource/timer-nxp-pit.c:329:8-25: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "PIT timer:starting" (expected suffix
> (':online',))
> ./drivers/clocksource/timer-rzn1.c:368:7-24: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "clockevents/rzn1/global_timer:starting"
> (expected suffix (':online',))
> ./drivers/hwtracing/coresight/coresight-core.c:2041:7-32: WARNING: cpuhp
> state CPUHP_AP_ARM_CORESIGHT_ONLINE uses name "arm/coresight-core:dying"
> (expected suffix (':online',))
> ./drivers/irqchip/irq-riscv-aplic-direct.c:316:3-20: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "irqchip/riscv/aplic:starting" (expected
> suffix (':online',))
> ./drivers/cpuidle/cpuidle-psci.c:210:7-32: WARNING: cpuhp state
> CPUHP_AP_CPU_PM_STARTING uses name "cpuidle/psci:online" (expected suffix
> (':starting',))
> ./drivers/cpuidle/cpuidle-riscv-sbi.c:177:7-32: WARNING: cpuhp state
> CPUHP_AP_CPU_PM_STARTING uses name "cpuidle/sbi:online" (expected suffix
> (':starting',))
> 

Thank you for sharing the output! I verified that it is the same list that it
flagged for me with the regex fix (all of which are addressed in my patch
series, except for bL_switcher and tick-sched which used 'predown', that I left
untouched for now).

> I am not sure whether environment difference is playing a role here.
> 
> $ spatch --version
> spatch version 1.1.1 compiled with OCaml version 4.13.1
> Flags passed to the configure script: --prefix=/usr --sysconfdir=/etc
> --libdir=/usr/lib --enable-ocaml --enable-python --enable-opt
> OCaml scripting support: yes
> Python scripting support: yes
> Syntax of regular expressions: PCRE
> 

I think it is the regex syntax (PCRE vs Str) that's different between our
respective installations:

$ spatch --version
spatch version 1.1.1 compiled with OCaml version 4.14.1
Flags passed to the configure script: --prefix=/usr --sysconfdir=/etc
--libdir=/usr/lib --enable-ocaml --enable-python --with-python=python3
--enable-opt
OCaml scripting support: yes
Python scripting support: yes
Syntax of regular expressions: Str

Since my setup doesn't work without the fix I posted earlier, can you check if
your setup works even with that fix applied? If yes, you can fold that fix into
your v2 patch.

[...]

> > With this fix, I got 19 mismatches flagged. So, I applied my cpuhp state rename
> > patch series [1] on top, and re-ran the coccinelle scripts to see what was left
> > out, and the following mismatches were reported:
> > 
> > 
> > ./arch/arm/common/bL_switcher.c:779:7-32: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "arm/bl:predown" (expected suffix (':online',))
> > ./drivers/hwtracing/coresight/coresight-core.c:2041:7-32: WARNING: cpuhp state CPUHP_AP_ARM_CORESIGHT_ONLINE uses name "arm/coresight-core:offline" (expected suffix (':online',))
> > ./kernel/time/tick-sched.c:692:7-32: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "kernel/nohz:predown" (expected suffix (':online',))
> > 
> > 
> > Of these, I think the coresight one is a false-positive. That subsystem only
> > registers a teardown callback, and therefore the :offline suffix is actually
> > appropriate. For the other two related to predown, we can probably rename those
> > callsites, but I'm not sure if they were named as predown intentionally to
> > suggest the CPU down-prepare phase (which is a remnant of the earlier design of
> > CPU hotplug phases).
> 
> Agreed, I will update and send v2 for the :offline.
> 

Thank you!

Regards,
Srivatsa
