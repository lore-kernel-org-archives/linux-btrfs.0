Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797887734;
	b=ArMMYqOxRKWpWVCE/hVK0BOktungQzFzR8Hf0AohKhgX05gz0K5H+qCbhUVN/59rbSxk
	 1Zrr9yKPyG3aLXMAGxj2Td6AjyIarrkbxCPjIskLVBruz6tXLf05HVFPuELNSjn8P6G3d
	 1ww1cOzorj2bebL3z+Mgi7b+pylS9LFCkwrC4ORKWxZLKkzZf0CLL6vOPZvg2NEttXumJ
	 hshLCvrDzAWIWVMImrkCzByjPMZblzSCAjAaxbIQITCxkp8yOFzie5kYrVfSxSZiHjqio
	 JFhpM/9jEFR7xt/SLlFYFxY2zfGg203fNgLP8Q7orxqPnHFgj34yxNM0KO1KvkriEGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=fvmwZ5rGoS21meougpRUY3ZwgDO3gFoJB2tyfP7PjZ0=;
	b=bX7dOw6ekJOwwkDW4rJvRZ5nQ8rtOXNgq95vAeIrTrtmmYi2N+MtRn1zV2LICHPAdIiQ
	 WUSNEQ+4AypK1GnYidLPLRFab8lwb/yQjSsn/uAA05SD3djbags+fUrQ3GmuGQfXlUTxl
	 snW+gdNFgkAVqszZ1hBx5xMP2Aa9+jL5SrAfATKjC0yE3mNOyFLFenywl6MgzlRb6e2R3
	 OsdqdYgCyZH0qWCWAyQWAc/z1N1H5pLVyTbSr5WOUtLoVNqh0TQseUXdaWXbcz23PORaU
	 i7a8SMBIsLFiSustQuBKpX+RVaqngmxGP5sFvOWRY4ct6MSfwmdZXtSvvU3B+H7aexQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="URpe/l1r";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC973606A33C
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 21:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC973606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=URpe/l1r
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f03f54a003so101518e0c.1
        for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 13:15:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797887733; cv=none;
        d=google.com; s=arc-20260327;
        b=PturK4BIS5+HL6g6d5k/FpuKPv+UyuR8OVWpnGT28gDO7ccvw/iV4fnfZcGusZMRM6
         RQyTZRg+aZwAUDczBjsCwxHRdb4pPNGS1p3rUlmQziRUl9P+q2OeMktDM8NvFnqjkc/V
         kwDEiVycIEcs7CmjQ6GdrrDPvERFwhVmey01XU0eWkTK6ybIigZ7d2TL9fI1GQUhZ3NN
         n6Vgu3SjJ9GHV1k4jnzrcXfSlqWsntya7wOJq91pXw2YAGgJOrA3CE2jZaiaNsClNqx7
         1IhAdW71UUKZ9dFNHO0keTgjtSV73Egpb+c2UoHwafWf9UmyHo9Hlav1CNVYCcTYOIPE
         snWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=fvmwZ5rGoS21meougpRUY3ZwgDO3gFoJB2tyfP7PjZ0=;
        fh=gccavu6KskZuhdxKZGGZqKbRpE8AZv+Jw1v9OVMw784=;
        b=BGhV2LVhAC5/6Kbjg4403Tq6ItnGLzMuqRU872PurePpKI3kIicUqk2wMClLNLitf+
         7rhkqLr4rVFkfcowcikU0k6uv3M/sOJ/Z+zABYJycPRpA+1vR5jd6UgTfTPxtMS0tLYE
         v98D+TfGnDvbNhI4xljs2FSXsk0t/LlAf0Y+5R2kKD2pJjoxLe+bqKKf/39/TvnKUHqC
         YBLc5SHp8PZYcK4loMPFlCO1KlUE1TIeimfK3gl1YZeZY2HREukyn7h+X/FM/pH1isJx
         e0jfK4SdT+nyDandptcX4NvPMlMqHGeHsXUHcK2M8XEHDS1UynD/xTN4h7h4jPypiToG
         n8NQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797887733; x=1798492533; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fvmwZ5rGoS21meougpRUY3ZwgDO3gFoJB2tyfP7PjZ0=;
        b=URpe/l1rl/DsuxjiF1AmW5ZtLXJQ2xZ/hxeUKD7uUWiHFYnSNMWQfLvIpniMN/YyhK
         VFDp7aCS1SJxBMc1BeSqishGNHegr98Qw4Gpc9xZx00CFD7aIaaanJ4M/DH+qYCe0Qce
         9KMpaCLRDj5yOj+OMR6t4aEUXvB84HpEeNl3cb2X98/3EiCeLuwWv+FYZEUS+ha4P8Jq
         roOSNmr912y9AuXhw1hjmePMtl0FDhh4zqNxV6iUhPGESOLmpJ24DlaA43qIuT6E9Ydk
         ds8SEyXls1EVp/qoYoQTH7IIFrsy89g5xLNMRaC+J1SStv21Irs1EAaCuCtilQv6W9IV
         x49w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887733; x=1798492533;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fvmwZ5rGoS21meougpRUY3ZwgDO3gFoJB2tyfP7PjZ0=;
        b=T+JAsCLrskad43hCsw05KniC8VR1xiaajSqCjwv1RxUeAITa2Mb7mxJPUwTm6C5rdG
         YqtBpNr8UUcUGepor9RNRqLn8StYcina83IMOdALbPNsDdtBL/pB2z6KcjNtrVEsQ1sL
         LH3CrnhjLu8+0RWWQXf9MUTwh2AAeqEYHwgEMDOmBvw1aObvLScRaBiFFUsAn+1nueu6
         7FQV7jO6ADeb21LH3fyuIrsEShc6c7jtB4jP1pRjaBgCUcHRYY57+qzZRnXR6EzvhZLg
         2NdJFnZ8OGpxaDQ5al1bxLqL3YgZofpe5ttpIZ7jBWk+Q9yFPWCQB+jn5e0ITteFyetQ
         ZYYQ==
X-Gm-Message-State: AB4q+uEY8MyGgRMxuHOQIBOHvjbXshfB4NsauVOpy3lRDCLz0zCxydA3
	4n4bPLm8y7UdXwCeODMNwOZoHKJ3Mma7jYKW2yAbDB0WIvwYJGatW7imGccKZ/jzNTJ43N15rvg
	qYmPjA1BxDRpDyyp9KzmmbF/FXK0re+KOwA==
X-Gm-Gg: AZFdTZc43T3Mqp9+59CH0tGwqQg2Oo7MPDRQf0D9HmXY0TXKEfT7TOwTR8yjFyZqxmo
	LtMU7JIreFWogEahudTz4rtS8Z2dMaDochDuv6GFRPOJGGdhia5whg2XM9jf0FIga3afLYzLlaw
	9csiD+2tEtQ5A2Y1O5xUxFJjZPTvTkzj0fFs/kJ+FwkHGhYtM3fIJC8wyfZrWBeRESj1YoK0zQw
	1Hnp1rGPoK0WP4x8pFHkDmq+3gvLj7kp1Mo/WmsnEwwf680KOsyu5U/Jal5VC8N4E42vDTQWtv7
	NxXDpJfOfEt9TkpbBV4SbeibeyPbSWeeA9zrg9hZHlOMAfgWO/Fe0DOAMh6SWMXmE/BvVc4biLB
	OT/a2w9GflxkirSu35kNdg/zUCv1nvhQSZnwnvT1EbMRYg2j/qZnzRrCAP9vNUSmSvIEEhEmRdY
	2zTYMS/UYCkqJu66wCOv9WQ3sA/a1ERDiG0aUSkYMLJi8s2n3s3UZmLjpbFUavqUMBuAvqDprBI
	PASMxjOdW+PzlrT5IttI7lshg==
X-Received: by 2002:a05:6122:4a45:10b0:5f1:e019:fc1c with SMTP id
 71dfb90a1353d-5f1e019fceemr1933386e0c.19.1797887732776; Mon, 21 Dec 2026
 13:15:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 16:15:32 -0500
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: peder.bergan@gmail.com
Date: Mon, 21 Dec 2026 16:15:32 -0500
X-Gm-Features: Aa3M54rU9KKUl5yL0mvhbdGTWDp148QWHGRWAqlP0s6bnqOQWUJ9blc9TxRtIf8
Message-ID: <CAKHwh-ED8y+c0SsQ+jhuQy2BYNh4wuuvga70e8PqX-ezKUfVwA@mail.gmail.com>
Subject: Re: [PATCH 4/4] btrfs: defrag: check ordered extents once for ready folios
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Qu,

> Have you tried with larger folios, e.g. 4MiB file with 2Mib huge folio?
>
> IIRC that should only require 2 btrfs_lookup_ordered_range() calls.

I've tried this now. I enabled CONFIG_BTRFS_EXPERIMENTAL with 4 KiB
sectors and verified that the file had two order-9 folios. I got 16
calls with and without patch 4. btrfs_defrag_file() processes 256 KiB
at a time, so each 2 MiB folio is checked eight times.

I used btrfs filesystem defragment -czstd to target the whole cached
4 MiB file regardless of extent size. I traced the folio allocations
during buffered writes and counted btrfs_lookup_ordered_range() calls
during defrag, keeping patches 1 to 3 applied on both sides.

  Folio size     Before    After
      4 KiB        1024       16
     16 KiB         256       16
     64 KiB          64       16
    256 KiB          16       16
      2 MiB          16       16

You're right that larger folios reduce the number of checks. Once
one folio covers the target, there's nothing left to batch. The TODO
in defrag_prepare_one_folio() would help when allocating new folios.
It wouldn't change the size of the ones already cached, which is
where this patch helps.

> Why you need this new header?

<linux/swap.h> declares folio_mark_accessed(). I left FGP_ACCESSED
out of the speculative lookup so that if a later folio is busy, the
fallback won't mark the earlier ones accessed a second time. I call
folio_mark_accessed() once the whole batch succeeds.

Thanks,
Peder
