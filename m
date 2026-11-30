Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11926606A31A
	for <cocci@archiver.kernel.org>; Tue,  1 Dec 2026 12:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=mdVze9Y+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:message-id:references:mime-version:
   in-reply-to:subject:reply-to:sender:list-id:list-help:
   list-subscribe:list-unsubscribe:list-post:list-owner:
   list-archive;
  bh=Ias4qiLcFGm506huRaFDW2fBv+LNZTG2b8x0xF0LvMY=;
  b=mdVze9Y+iEbos3zNSG74RuHS1QSmSIyi3pmW0t2X9Aja+0xD8SvH7mds
   bJBaCfm6vpfLed7DIPoZ1kIml9GaMDLfWphrz/vtlTWoJP2rLwjGi1afb
   3D2nDFNzdoVxGrtqQNd9j5tNQIARVxun1iS8J14eW7xgnOWjxN8z0Dla+
   Y=;
X-CSE-ConnectionGUID: /jW7IgbeQy+4/VcBoZtR3g==
X-CSE-MsgGUID: EkOhfxx7R8CNq2/9MGQW7g==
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
X-IronPort-AV: E=Sophos;i="6.27,244,1787004000"; 
   d="scan'208";a="308265359"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 01 Dec 2026 13:11:55 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id 6F95382F94; Tue,  1 Dec 2026 13:11:55 +0100 (CET)
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 3BEAB80072
	for <cocci@sympa.inria.fr>; Mon, 30 Nov 2026 04:37:38 +0100 (CET)
X-CSE-ConnectionGUID: majuHtENR9ygpOAld7rY2A==
X-CSE-MsgGUID: mEw3no6USc+uZ0+sqR7GHQ==
IronPort-SDR: 6b0cef81_MegmcA3nZP4thJpWTnxKoQtZW84mv32p/WYfSk2Atkr4jB1
 r38SaXAS+PjkKiFwU2SyRZ1ZAdFKzAZIDb4Y7Dw==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0HwAAA47gxrj3u8fblaglmBblOBC2IyBAtJBI1OhlmCB?=
 =?us-ascii?q?B0DMGOEZ4x3iWOBVYF8Ag8BAwELAQFEDQQBAQECBIR+Ao4kAh4HAQQwCQ4BA?=
 =?us-ascii?q?gQDAgMBAQEBAQEBAQEBAQsBAQEEAQEBAgEBAgQDAQEBAQIQAQEBAQEBOQVJh?=
 =?us-ascii?q?k8NjBoBgSSBJgEBAQEBAQEBAQEBAR0CDX4BAQEDJxMGAQE3AQ8LGC4QIwEFA?=
 =?us-ascii?q?RwGARKDAgGCIgdLAwEDDa1Gi3CBATOBAYIMAQEG3iADBhUBgTeIYgGFejuDS?=
 =?us-ascii?q?XongiiBFYJ0OD6CSoFbhmSCJoEMkC+IV1J4eCwBVTUMgSUQMwMgCi8vFA0PA?=
 =?us-ascii?q?RIPBBYFgS4MDCcSKSgecwYFEiAqQEIBMCuBEoEDCVKBKyZdAQIfRC0VTgEDA?=
 =?us-ascii?q?oEiAgaCS4EjXQIBRkEOB0VTCSVDEkckIggSCQETGiwKgRo1RSY/FWcMCxoFG?=
 =?us-ascii?q?kcIAgsCDHIoERATHRwkLwUXJjwbB4EMJx0bFw4CKAYVIQuBMD03Bg8ZlUmCV?=
 =?us-ascii?q?j8HH3AFJoEgaAMJKQsCkxcWkAmCHqEUB4QkjCSWGgODbpNQDjySVYgLkH0ji?=
 =?us-ascii?q?22BepsQAgoHCBEkgUQ6gVxwgzcSAT0DGQ+OKxAJg2CFE4oqvkA4NAIBAQE4A?=
 =?us-ascii?q?QEHAgcOAwuBaJA0gUwBAQ?=
IronPort-PHdr: A9a23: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
IronPort-Data: A9a23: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
IronPort-HdrOrdr: A9a23:gOZR7aBt7/zkvnzlHelh55DYdb4zR+YMi2TDGXoBLyC9Vvbo6/
 xG/c5rqCMc7Qx6ZJhOo6HkBEDtewK5yXcx2/hvAV7AZnidhILLFvAb0WKK+VSJcECOlNK1l5
 0QCJSWY+eAdGSS4/yKhzWQIpIOxsKY+Lukieqb43BmVhFydq1shj0XNi+rVmNzACdJbKBZKH
 Ne3KR6TvibFUj/p/7adxo4Y9Q=
X-Talos-CUID: 9a23:u7zCYGMVCHA3uu5DXSBl6W4IN+YfI2zS1FD5J0PnE1czYejA
X-Talos-MUID: 9a23:OZ18awiJS5kPe5gUmUdWcMMpMep3uKKpVn02mtYbiZHHLjVKZBi9tWHi
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,242,1787004000"; 
   d="scan'208";a="307926793"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDGmhpDIr762GnYzR7Sg2Gv+GPPNTDR2lI9YqF?=
 =?us-ascii?q?oCY2fM+yT1iyhK3jD0+yDGWsrPP0i8Y1xj0P00YnHnzIH0SxWMx8MHi6?=
 =?us-ascii?q?EmyHqFxZfDfWwcYQ7zkWB5XB9xIOK5XjAGTJY64Zw2T6BZzaeHjGD72J?=
 =?us-ascii?q?4GI8Lu9/FWBFy/t1fQ+bPSVQ=3D=3D?=
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
  by mail2-smtp-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:37:37 +0100
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id DC5983F16E
	for <cocci@inria.fr>; Mon, 30 Nov 2026 03:37:36 +0000 (UTC)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869c59c491so659752eec.0
        for <cocci@inria.fr>; Sun, 29 Nov 2026 19:37:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009855; x=1796614655;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ias4qiLcFGm506huRaFDW2fBv+LNZTG2b8x0xF0LvMY=;
        b=y3dvtvUZLPjPlhMuZ4zNjG/z1pX0Nmgkw1M2RPy/Ml3NwNJG4Gst1nOMPk2iRcgwTL
         boWqrcfXNcSD0ngEjSbASLxA+Dt/sYf5JWrp8G686Ihf+d3QvqaCD4BvsfV4hFnPJ40L
         jiYEuFtccptTk3/Uga/N/4kVEvPNUXnXQrN3vj/5kvua0gI9llqO7vXjY0XfUS9BUp9U
         FsNURcyFXk2XUHjYC8Pg0jvDkbjaKiLk8fjFneMfI092ifMCFrFdHbDbvmo6866nQyNT
         o+4FlJxXP00i7lxLtWk2jnPr442yuomWwCFiYmUQeDzTneVQFVb9zaFwHn2dW1W9UHLF
         wxFg==
X-Forwarded-Encrypted: i=1; AL+hErEZlsw0TJNrG84QhXkPf8I5yFNN5p2yvISWmiOLPHuWwYoPadoz0i6P97GE/THmaX6WeTCsqw==@inria.fr
X-Gm-Message-State: APuU4Z/6Ve2JvHNGAS3FZkcMIOLlaM9UN1b93UvGR2toSZmdHtYZDEAf
	HtN5nKcaMqjwBK1NfvSab0ubtlVumGgzYMHCONqYp+tXciQaV0Kjdi0cASRSq4eKDq57UfIfWDh
	9s/OWzRJyKB89sP2bRcobWQgDcLvxRNMAot9EYZZJ+ClnLZr9TlvGofX2E2vt9Qo=
X-Gm-Gg: AZFdTZdkNjBeXaF+Nj8XcOJnMiU7wmxwu5dgweNn/hIBkYHt8XRvqyVibe84MCBC+8Y
	btp+GOzBuitBuwXfZNdqRpII7TlweuYnLtPS8JVyjcY1Ylc4+76Rw1sOIh1YioMD6g2bgA7larf
	s1XHgFd9rYTsrlwCMDE+lWmHos2CEX0k+fgkB6cksaQNCgMtTaaalea7wIPIJxHCiuKhmMYNC/A
	d52v2b2z5JB+sJG7o8MzNI+91gLvoXyhhVDIVwrE7GA+cUYrx3LwkJJ48wAI52UhPSVLZu6vLjQ
	guWiMmWHIBbzzqWl0MmqaluajZlW8zwhKxkZAbpL9ARwo3IOFzku0tB3iw2xofnuhEkGKfKdhDd
	qWHEINtF+gAZCYXId5cTDXaL2TSQGrhEc6qt5ClHbRhGsmPcSsk3p7sbnBQMbUvVPBkZFlMBJan
	Y5b/wNt1tvePZ1O33exqPkCxiZcfukDTWeWnPJruLAbeGIu4IkPcnyvEFlYEextO66qdpGH/U63
	hCNzRJFPDGxwnUxOsR39Y6Cp4rLY2KJwpxGDTmt1g6xPMaBEfCPIBGaDMj7i65AzJnDEj08ujrE
X-Received: by 2002:a05:7023:a5b:10b0:147:d430:7322 with SMTP id a92af1059eb24-1b556850746mr44671833c88.1.1796009855206;
        Sun, 29 Nov 2026 19:37:35 -0800 (PST)
X-Received: by 2002:a05:7023:a5b:10b0:147:d430:7322 with SMTP id a92af1059eb24-1b556850746mr44671801c88.1.1796009854657;
        Sun, 29 Nov 2026 19:37:34 -0800 (PST)
Received: from localhost (2001-b011-2008-63d2-c51c-5f26-7cff-775c.dynamic-ip6.hinet.net. [2001:b011:2008:63d2:c51c:5f26:7cff:775c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm68133562c88.4.2026.11.29.19.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:37:34 -0800 (PST)
Date: Mon, 30 Nov 2026 11:37:33 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: Markus Probst <markus.probst@posteo.de>, gregkh@linuxfoundation.org,
	jirislaby@kernel.org, hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com, mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com, Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>, cocci@inria.fr
Cc: linux-serial@vger.kernel.org, platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org
Message-ID: <awzvHQA6JltwVYQ4@an-XPS-15-9520>
References: <cover.1792856688.git.an.wu@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1792856688.git.an.wu@canonical.com>
X-Validation-by: victor.gambier@inria.fr
Subject: Re: [cocci] [PATCH v6 0/3] serdev: handle devices without an ACPI
 or device tree node
Reply-To: ChunAn Wu <an.wu@canonical.com>
X-Loop: cocci@inria.fr
X-Sequence: 3829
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/rpWSS_5sMT9GfbuVFN_DTg>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Oct 25, 2026 at 10:03:14AM +0800, ChunAn Wu wrote:
> Driver-created serdev clients without an ACPI companion or device tree
> node currently have no modalias and cannot be matched to a driver:
> their modalias sysfs read returns -ENODEV and their creators force a
> bind with device_driver_attach().
> 
> Backlight function on dell-uart-backlight is not affected: that class
> device is registered independently and gets its own add uevent. The
> user-visible breakage is the failing modalias read on an existing
> serdev child -- Checkbox dkms_info_attachment aborts with
> "OSError: [Errno 19] No such device".
> 
> Resolve the two long-standing serdev-core TODOs by letting the creator
> pass a modalias to serdev_device_add() and giving the serdev driver an
> id_table, modelled on the SPI bus. ACPI and OF match first and are
> unchanged. Convert dell-uart-backlight and the Lenovo Yoga Tab 2 Pro
> fastcharger to this path and drop their force-attach workarounds.
> 
> Changes in v6:
> - Patch 1: switch dell-uart-backlight and yoga-tab2-pro-1380
>   fastcharger over to the new serdev_device_add() signature with
>   modalias=NULL so the tree keeps building through patch 1; patches
>   2/3 then switch them to a real modalias. Fixes the bisect break
>   that sashiko-bot flagged (true positive, Markus Probst confirmed).
> - Patch 1: wire up struct serdev_device_id in modpost, modelled on
>   the SPI bus: new DEVID() + DEVID_FIELD() entries in
>   scripts/mod/devicetable-offsets.c, do_serdev_entry() and devtable[]
>   entry in scripts/mod/file2alias.c, and the device-id/serdev.h
>   include in include/linux/mod_devicetable.h. Also add
>   serdev_device_id to scripts/coccinelle/misc/of_table.cocci.
>   Reported by sashiko-bot; the two in-tree firmware-less clients do
>   not need MODULE_DEVICE_TABLE(serdev, ...) because the same module
>   creates and drives their serdev child, but the plumbing matches
>   the other buses in case out-of-tree users want it. Markus Probst
>   confirmed as true positive.
> - Patch 1: drop the unused `#include <linux/string.h>` from
>   include/linux/serdev.h. strscpy() is used only in core.c, which
>   already pulls string.h transitively. Reported by Markus Probst.
> - Patch 1: drop Markus's v5 Reviewed-by. The modpost wiring and the
>   dell/yoga NULL-stub bisect fix are new code he has not seen; the
>   tag belongs on code that was actually reviewed.
> - Patch 3: drop the "serdev driver MUST be registered first" comment
>   in yt2_1380_fc_module_init(). With id_table matching the order of
>   driver_register vs device_add no longer matters. Reported by
>   Markus Probst.
> 
> Changes in v5:
> - Patch 1: restore is_serdev_device() guard at the top of
>   serdev_device_match(). Dropping it was correct when match only
>   called acpi/of helpers, but Patch 1 also adds
>   serdev_match_id(sdrv->id_table, serdev->modalias), which
>   dereferences serdev_device-only memory. Since serdev_controller
>   shares serdev_bus_type, the driver core calls .match on controllers
>   too; without the guard, serdev->modalias on a controller reads bytes
>   from inside host/nr/serdev/ops, and strcmp() can walk past the end of
>   the controller struct. Reported by sashiko-bot on 2/3 and 3/3.
> 
> Changes in v4:
> - Patch 1: drop the dead is_serdev_device() guard from the match
>   callback, and dereference serdev once at the top
> - Patch 1: drop the "large enough" comment on SERDEV_NAME_SIZE
> - Patch 1: in struct serdev_device_driver, place id_table right under
>   driver, next to driver->of_match_table and driver->acpi_match_table
> - Patch 1: merge serdev_device_set_modalias() into serdev_device_add()
>   so the modalias is set at the only point where forgetting it would
>   matter; internal firmware callers pass NULL
> - All three patches: tightened commit messages and moved the v2/v3
>   changelog narrative out of Patch 1 into this cover letter
> 
> Changes in v3:
> - Rename struct serdev_device::name to ::modalias; dev_name() is
>   unchanged
> - Model matching on the SPI bus: add struct serdev_device_id and
>   id_table; drop driver->name matching
> - Add serdev_device_set_modalias() helper and SERDEV_MODULE_PREFIX
> - No MODULE_DEVICE_TABLE(serdev, ...) support: both in-tree
>   firmware-less clients are created by the same module that provides
>   their driver, so udev has nothing to autoload
> 
> Changes in v2:
> - Instead of silently returning success with no modalias, use a
>   creator-supplied name as a "serial:<name>" modalias fallback and as
>   the matching key, so clients can bind through normal serdev matching
> 
> v5: https://lore.kernel.org/lkml/cover.1792831564.git.an.wu@canonical.com/
> v4: https://lore.kernel.org/lkml/20261024022930.2704030-1-an.wu@canonical.com/
> v3: https://lore.kernel.org/lkml/20261023052717.2577234-1-an.wu@canonical.com/
> v2: https://lore.kernel.org/lkml/20261022032842.2492572-1-an.wu@canonical.com/
> v1: https://lore.kernel.org/lkml/20261021092124.2306053-1-an.wu@canonical.com/
> 
> ChunAn Wu (3):
>   serdev: handle devices without an ACPI or device tree node
>   platform/x86: dell-uart-backlight: Bind through normal serdev matching
>   platform/x86: lenovo-yoga-tab2-pro-1380-fastcharger: Bind through
>     normal serdev matching
> 
>  MAINTAINERS                                   |  1 +
>  .../platform/x86/dell/dell-uart-backlight.c   | 18 +++---
>  .../lenovo/yoga-tab2-pro-1380-fastcharger.c   | 25 +++-----
>  .../platform/x86/x86-android-tablets/core.c   |  2 +-
>  drivers/power/sequencing/pwrseq-pcie-m2.c     |  2 +-
>  drivers/tty/serdev/core.c                     | 62 ++++++++++++++++---
>  include/linux/device-id/serdev.h              | 19 ++++++
>  include/linux/mod_devicetable.h               |  1 +
>  include/linux/serdev.h                        | 11 +++-
>  scripts/coccinelle/misc/of_table.cocci        | 16 ++---
>  scripts/mod/devicetable-offsets.c             |  3 +
>  scripts/mod/file2alias.c                      |  9 +++
>  12 files changed, 120 insertions(+), 49 deletions(-)
>  create mode 100644 include/linux/device-id/serdev.h
> 
> 
> base-commit: 9e947d96915af63e28896caae85a81b74855621b
> -- 
> 2.34.1
> 

gentle ping
