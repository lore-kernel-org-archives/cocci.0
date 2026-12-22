Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DA2606A334
	for <cocci@archiver.kernel.org>; Tue, 22 Dec 2026 14:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=JEf/kO/F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:to:cc:references:from:
   in-reply-to:content-transfer-encoding:subject:reply-to:
   sender:list-id:list-help:list-subscribe:list-unsubscribe:
   list-post:list-owner:list-archive;
  bh=C0/qJ9xfihe76DnnU5ttRmV9TRJKdhdyU/bLUSeex9A=;
  b=JEf/kO/FZjayfaXugRUPy7vcIiAORAv83cmJ8LMWNvXSnBJyjLhtp9aY
   iALyA7q0e20GqHgGgDrd6RijGirEOzlAovcngBXBzdPUxGJckIkYX7eb9
   TE/BRv9aEnBQbAiQp9Wz9OJIGXs2ndAH8WlbL0rjmjIGlAlGwM0qdSPiK
   c=;
X-CSE-ConnectionGUID: OFyb/uCMQGu7HRIxh5qcqQ==
X-CSE-MsgGUID: 9rOrEBxaSPajpCf9rNBJCw==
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
   d="scan'208";a="311632055"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 22 Dec 2026 15:06:44 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id 6168382287; Tue, 22 Dec 2026 15:06:44 +0100 (CET)
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 6204B806CF
	for <cocci@sympa.inria.fr>; Tue, 22 Dec 2026 14:51:57 +0100 (CET)
X-CSE-ConnectionGUID: qiUw5OACQ3m0/8aSIyA6tw==
X-CSE-MsgGUID: MLK2x+qxTWOJHrDEU7I55A==
IronPort-SDR: 6b2a807d_X2dL76slXtj/eGbiDbMYZT3yAx+FclNPyZxmC29VssueHB9
 vJWfk7bupxDJvcnQ2UTn4CrpaO2JdPR8ch/clIA==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0FJAAClfyprcraaTQ1aHQEBAQEJARIBBQUBgX0HAQsBg?=
 =?us-ascii?q?kCBbDMHCEmEWpF3E5xBgVWBPz0CCwEDAU4BAgQBAQECBIFLgzMCjicCHwYBB?=
 =?us-ascii?q?DEIDgECBgUBAQEBCwEBAQQBAQECAQECBAMBAQEBAhABgQyGTw2MGgGBJFENS?=
 =?us-ascii?q?AEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBARECDV4BAR0BAQEBAgEREhUIAQE3A?=
 =?us-ascii?q?Q8LGAICJgICVgYLCgEBgn6CIwckJwYCqx8Bh1YBAQKKG3qBMoEBggwBAQbcN?=
 =?us-ascii?q?YFsCRWBCi4BiEccAQVvhG+EIHonFQEFgQaBB4EVJw6Cdz6EWINHgmqCJoEMm?=
 =?us-ascii?q?kVSeBwDWSwBVRMXCwcFgSVDA4EGI0sFLR2BIzsPCBEeWBsGBRIgKkBDW4ESg?=
 =?us-ascii?q?QNbgSsmXQECH0QtFYF1AoJQgSMCWwIBRkEOB0VTCSVDEkckIggSCQETGiwKg?=
 =?us-ascii?q?Ro1PAkmPxUMWwwIAxoFGSYCHwgCCwIMcSgREBMdHCQvBRcmPBsHgQwnHBoWD?=
 =?us-ascii?q?gIlBhMfC4ECGAUHZgcVJxYSbT03CgsZQZZCgyKBDoE7dZNekB2BNmihFIQto?=
 =?us-ascii?q?WcGDwQvl2qTCZkIo3A5hHCCGwE4gVwzEw8bFYMiUAMZD44iDBaDYMtSPTU9A?=
 =?us-ascii?q?gcCBw4DC4VEAQGMVoFOAQE?=
IronPort-PHdr: A9a23:r37H/hHqM96awY/D0Uk5nZ1GfzhFhN3EVzX9CrIZgr5DOp6u447ld
 BSGo6k20xmRBM6Ct6sb06KW6/mmBTdep87b8TgrS99laVwssY0uhQsuAcqIWwXQDcXBSGgXO
 voHf3Jeu0+BDE5OBczlbEfTqHDhpRQbGxH4KBYnbr+tQt2agMu4zf299IPOaAtUmjW9falyL
 BKrpgnNq8Uam4RvJ6gzxxfTvndEZutayX5nKF6OnRvw+tq78Jp//yhNof4s+MBNXKTgc6gkU
 7BUCSktPnwo6sHsqRTMQgyD62cGXG4LiBRIGQ/F7B/7Xpf1rCT3s/d21TeZM8PrU706QCyu4
 ahzRhDnkSsKKTE3/nzPhsN/kKxUrhShpwdiw4HPe4GaKOB+fqLGctwEQ2dKQ9tcWDZAAoO4a
 IsPEvYBMONFpITzu1cCsR2zDhS3Cejx1jFHmGP53awi0+QgDw7G2hAgH8kTu3jQtdn5KbseX
 fywwKTO0D7Nbe5Z2S3l5YbLfB4urv+DU69uf8fPx0khFwHKgUmfp4H+IzOY1P4Av3SH4+Z+V
 ++ijXMspQFrojiow8chkpPHhpgPxVDf7yp5xoA1KselQ0B+fN6kFYFftzuHPIVoX8gsXnxjt
 iEnwbABoZ67YDMKyJE8yh7bavyHdZWI4x35WOaUIDd3mGhleLWkhxa1/0ig1vfwWdWz0FZPt
 ydIlMTHuX8R2RLJ8MeHVud98Vm72TaJzw3e9/xJLEIomKTUNZMvzaI9m5kTv0nCHCL4mEH7g
 a6Ze0gq5uSm5Pjqb7vnq5OAM4J6ihzyP6szl8G/Hek1PAYDUm6G8uq/zL3u5VD1TbtQgvA0k
 KTVqo3WKMQUq6KjHgNY0Zgv5w6/Aju4ytgUgHsKIExfdB6ak4TlJUvCLO7lAfq7hVmnjS1ly
 OrcPrL7B5XANnjDn6nlfbZ680NczAszzdZC55NbEL0BJfPzVVPrtNzfFR85NAK0w/r9BNph0
 YMeXHqDAq6fMKzMrV+F/v8jLueWaIIXujvxMeUp6v7hgHMjhFMQfrel0YMSaH+iH/RmJ0uZY
 WDrgtcECWoKphY+TPfviFCZVT5TZnCyX78z5z0hDYKmDJvMRpqqgLya2ye7EIFWanpaBVCLF
 Hfkb5+EVOsUaCKOPs9hlSQJWqSmS4A9yR6utRT3y6FnL+rR4i0Xr4jv1Nlz5+3JlBE97yZ4D
 8qH022VVWF7gnsIRyMq3KB4uUF9zk2M0KZijPxcEdxe/PJIUgY/NZHH1ex1Ecr+WgPHfteTS
 VapWM+qAT8rTt4pxd8BeF5yG8++gRDbwyqqH7gVmqSVCJAs/aLTwX/xKcVnxXve2qYvkkEqQ
 tFROm24haBx7RDeB4rIk0Wfiqarer4Q3CvM9Gif12qOu1pYUAl+UaXZR3wQekzWrdHh6kzfT
 L+uCLEnPxNZx8CNJKREdMHngElASvv7JdveZni+m32sChuQ3r2CdZLkdWoF0CXGEEgEnRge8
 2yaOAYjGymtu3neDCRgFV33Y0Pj7+1+qHSjQ0Eu0wyEclBvhPKJ/Us3mPidQrs3160NvCNp/
 zdpGFe0mdbfFNOEoyJger9daJUz+gEU+3jesllFJJW7JqZkjxY9bgF+pQvSny4/L80UidQxq
 VsuzQxvOeSd0VhbcCif04y2MbrSfDqhtCuzYrLbjwmNmO2d/b0CvbFh8w2LVGCBE0Mj9y8iy
 NxJyz6G4Z6MCgMOUJX3W0Jx9h5gpricbDNur5jM2yhKNq+5+iTHx8pvHPEsnw68ZNJ3NKKCC
 R+0FswRHc+1L+I23VOua0FMJ/hcoZY9JNjubP6awOiuNedkkiihiDFf/Jt4+kaN8TdsDOvJ1
 IwC2PaWwk2MUDKvxEy5vJXPkJtfLSoXAnL5ySXgA9tJYbZueI8QFWq0C8m2wMhuwZvsUGRf7
 1mtGxUN38rBlQO6SVv70EUQ0E0WpSbigi6k13lulDpvqKOD3SvIyuCkdRwdO2cNSnMwxVHra
 ZO5idwXRi3KJ0AgiQel6EDmxqNauLU3Lm/dRl1NdjT3KGcqW7W5t76LacpCoJ0ytiAfXOO5a
 FGcArnzxnlSmzv/BG52wDE9aiHsv5TyhRthj2yBan10qTuReM19wwve+M2JXeRYjV9kDGFzj
 TjaAET5PsH8pI7SyMiF673iETvxDM42E2Gj146LuSql6Hc/BBS+m6r2gdj7CU0g1iS90dB2V
 CLOpRK6Y4/x1q38P/g0GysgTFL69cd+HZlz14Uqg5RFk2AGnZC9+XsBjHe1NNRQw6Xla3QRA
 zUMxpSGhWqtkF0mNX+Py4/jAz+F3tBkT927ZH4GnCc85NpNE6Ca8PpPmi4/8T/a5UrBJPN6m
 Dka0/4n7nUX1voItAQaxSKYGrkOHENcMEQAjjyw5sul5OVSbWerK/2r0VZm2MqmB/eEqx1dX
 3DwftEjGzVx54NxKgCE3Hr244DiMN7eCLBb/gWIiBLoi+lTNYJ3k/sBny18Pmzh+3YizqY3g
 Adv0pezoIWcYzw2uv3mREcFanusN5lb8yqI7+4WhsuM2oGzAphtUi4GWpflV7PgET4fs+jmK
 xfbFTQ9rnmBHr+MVQSb6UpgszfOC8XybDfIez9AkIkkHUnHdyk9yEgOUT43n4A0DFWvzc3lK
 gJi4ywJo0T/oV1Kw/5pMB/2ViHeoh2pY3E6Usv6TlIe4wdc6kPSKcHb4Ph0GnQS5oG6qSSJK
 2qGd0JNDGoTXVeDCUylNb6rr4qlkaDQFq+lIv3CbK/b4/RCTPKgwZOpz5sg+jeHLMKUOXd+S
 fY83wAQOBIxU9SckDIJRSsNkivLZMPOvxaw9Bp8qcWn+ejqUgbitsOfTqFfOtJ191WqkL+OY
 qSO0T1hJ28ShfZujTfYjaIS11kIh2RyeimxRP4e4DXVQvuYm7cLXUdALXwscpIVs+RljlMFf
 MffjpmdOqdQtvcuEB8FUFXgnpvsfskWOySnM1iBAk+XNbOALDmNwsftYKr6R6cCxOlTshSxv
 36cHSqBdnybkCL1Uhm0LexWpCWaOgFO/oS8eQxqEm/tUJTtbRjzPNJsjDIwyKE5nTuTbihDb
 n4lLh8L9+3KpSpD55c3U3RM9H9kMfWJl26C4u/UJ4xX+fpnDyJolv5LtXQ3z7wGpCpARfFzh
 G7Ttos3+Bf5za/Wl2YhCUoU+VMpzMqRsE5vOLvU7MxFUHfAplcW6HmITg4NrJ1jA8HuvKZZz
 p7OkrjyIXFM6YGxn4NUCs7KJcaAKHdkPwDuHWueFBceSBavNGfClwpYkfqI8WaSoIR8oZ/p0
 slrKPcTRBkuG/UWB14wVsQFO4tyVyg4nKSziM8O+Gr4qRjaXsJBuZ7bEPmVBL+8TVTRxakBb
 BwOz7TiKI0VPYCuwE1uZG5xm4HSElbRV9RA8WVxKxU5q0JX/D1iX3U+jgj7Pxi17iZZRpvW1
 lYmzxFzauM3+HLw7kcrcxDU8TAonhB5mM2502nKNmGuav7tAccPW3C88kE1NtmTq+NdaQy0g
 FwiMTbPXbVKiLV8M2tsjV2E0XOgMfpdS7BUJhoRzuuQfPImzRJXrSD1nCevBMPBCJ1/hE0vc
 JW2qGlH1R4lZ9kwd/W4GQ==
IronPort-Data: A9a23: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
 J83q6awD7iq50Eu
IronPort-HdrOrdr: A9a23:/h0aL6tpAveBPyTHon7IePHk7skDWtV00zEX/kB9WHVpmwKj5q
 KTdYcgpHvJYVEqKQkdcLG7SdC9qRG1z/RICOwqUItKMzOIhILFFvAE0WKm+UyHJ8SczIBgPM
 VbH5SWYeeYZTNHZITBkWyF+r0boOVvnprY5ts2g00NcehzUdAb0+5mMHfhLnFL
X-Talos-CUID: 9a23:oyJWXmAyJHXiCwf6EzBmyVFJPekOSybYlDCAKnSZGE83VKLAHA==
X-Talos-MUID: =?us-ascii?q?9a23=3AQnSejQ6PtBYrNDO7Q7UP/l6RxoxNx4f0GAMUgak?=
 =?us-ascii?q?5nOukLwBdBmi80WmeF9o=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="311629948"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDEcfb8/jEesH7imjASPyqOSP5YyPkPm5k5Juv?=
 =?us-ascii?q?nJuzWZbQkrveE/4mR4s2oBdoePn3mTK44AtixanPLVRnpHeLzWov6FWQ?=
 =?us-ascii?q?XLOcwQr9ff2rPKgJeiBEvng1nHVQ53fC5C9gFvHnuPs1kt0Bn0AlmqMB?=
 =?us-ascii?q?3ki+zSE6KRsBCNA12pl5czAQ=3D=3D?=
Received: from linux.microsoft.com ([13.77.154.182])
  by mail2-smtp-roc.national.inria.fr with ESMTP; 22 Dec 2026 14:51:56 +0100
Received: from [192.168.1.10] (unknown [52.172.102.219])
	by linux.microsoft.com (Postfix) with ESMTPSA id E039220B7167;
	Tue, 22 Dec 2026 05:51:49 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com E039220B7167
Message-ID: <467038e7-ab50-435f-b370-37e82b1ab012@linux.microsoft.com>
Date: Tue, 22 Dec 2026 19:21:47 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Julia Lawall <julia.lawall@inria.fr>
Cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr,
 srivatsa@csail.mit.edu, tglx@kernel.org, peterz@infradead.org
References: <20261207092913.538214-1-ptsm@linux.microsoft.com>
 <7aa59762-8c93-a025-d313-54a3a03eb5e1@inria.fr>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <7aa59762-8c93-a025-d313-54a3a03eb5e1@inria.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Validation-by: julia.lawall@inria.fr
Subject: Re: [cocci] [PATCH] scripts/coccinelle: add check for cpuhp state
 name suffixes
Reply-To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
X-Loop: cocci@inria.fr
X-Sequence: 3850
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/tHD_LwXclFRTv6dTGN1p-g>
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1


On 18-12-2026 22:41, Julia Lawall wrote:
> Hello,
> 
> I didn't really find a better way to do this, because there are a lot of
> different argument permutations, and a lot of matching that requires
> regular expressions, which can be slow.> I did try just checking for : in the string rather than a particular
> collection of tags.  That gives some more results that may be worth
> considering:
> 
> ./arch/x86/kernel/cpu/common.c:431:1-18: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "x86/lass:enable" (expected suffix (':online',))
> ./arch/x86/kernel/cpu/resctrl/core.c:1140:9-26: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "x86/resctrl/cat:online:" (expected suffix (':online',))
> ./arch/x86/kernel/kvmclock.c:328:5-22: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name "kvmclock:setup_percpu" (expected suffix (':prepare',))
> ./drivers/clocksource/ingenic-timer.c:336:7-24: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "Ingenic XBurst: online" (expected suffix (':online',))
> ./drivers/cpuidle/cpuidle-pseries.c:473:10-35: WARNING: cpuhp state CPUHP_CPUIDLE_DEAD uses name "cpuidle/pseries:DEAD" (expected suffix (':dead',))
> ./drivers/iommu/irq_remapping.c:157:1-18: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "dmar:enable_fault_handling" (expected suffix (':online',))
> ./drivers/irqchip/irq-gic-v3.c:1409:1-26: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name "irqchip/arm/gicv3:checkrdist" (expected suffix (':prepare',))
> ./drivers/tee/optee/smc_abi.c:1641:13-30: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "optee:probe" (expected suffix (':online',))
> ./kernel/fork.c:890:1-18: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name "fork:vm_stack_cache" (expected suffix (':dead',))
> ./kernel/scs.c:110:1-18: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name "scs:scs_cache" (expected suffix (':dead',))

Some of these like scs:scs_cache, fork:vm_stack_cache are left out as I 
thought they were named intentionally.

Flagging ":DEAD", ": online", ":online:" are false positives I think.

My 'make' specified ARCH=arm64 so I think files under arch/x86 were not 
analyzed by the script.

Using regular expression is slow as Nicolas pointed out. v2 doesn't use 
regular expression and it is close to 60x faster.

> 
> julia
