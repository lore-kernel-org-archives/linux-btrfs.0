Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037036;
	b=HyM/aAoSGN99CFLaPjCYw/uSlpL4V1lYsPy4V3BetB3OoEbuwiXtAReiCWxrNGyA3Jrz
	 hW85OZhhy1GTmF/EHObQyQZMRqX3QSJ2zlBxDmL1SxxNY0lmS3wCq58yzeeQpNYJyIcsf
	 BoFOguTZAEFiK6EPIEWUPr0zlf8UEbTGhrT2bjHhCFGM6NLmhA5N4T16TyaXpB9/pUPB7
	 mNKjse1KnPvaijMVpBD7yPkFiQShVqeVbVJDssZk+BQ8yEl7U8Kk2l78iAcBogVEuJdEZ
	 N5Zfhrwj+vw2OWGiDJ6b72br9MMixsJl4CS8Jtte+C56yRciNBgBOv0iE2aTQVDed0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AB58yEqTyw8bviauNtGxxLTN3GE3ukfGWdiodpOQ5FU=;
	b=SJP5HjUtVImHFdoCEJTOZkbeBE8bjzVv9iM2xLzk9WZpDYEJzfsEeg0JSjOHa3ZBBo3C
	 eTKHuk5G/Y0KLwtglmCC/IJzjNxnAvY6OsRPYuf3tHOdi0tgeeBvvBjSV9ipP/5l7U3my
	 m1x7MqEASp4Ct8qq0vaxaKTCBEjIZaH4yazJ8CsE3gHfGreDP40aODyIQ6LlxkAYRJ4qi
	 szi6VpzfZLjrYeJ+vT2e73V6G0pS/hOKCcmLONmjTfUkf6Fs7a2dCWg3qBN+zqjfy+1o+
	 GAe/zQhxps+cnbJiDzgr7kQlhBOhVHi11/qO6vmMjnDehs7Y+OFO7IKfaWRkSRjjj5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hawIVnFC;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A42D606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 14:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A42D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hawIVnFC
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so15698045e9.0
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 06:43:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798037035; x=1798641835; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AB58yEqTyw8bviauNtGxxLTN3GE3ukfGWdiodpOQ5FU=;
        b=hawIVnFCJYsYR8/m4WYg3fpfO42G3hoHjHzSvStFkw54hwksS0fE8DcyY3XEa+Rx4A
         j7FaM2bbTWsnYChXhCjsgnegYpQTvuwHyJgxtPEh9KyvtDHwhn3vFNW8mhM5Ps5/wB7S
         zTFJQM7ACu1+XSLQNGxpaH96pkwxMcJdIuJ3LkLtb6x4AqlTYrTN+nZ2nZaFx0j5adNM
         gqNM4XRgRXPQooRku2ks3FgXXIvCSulRFw9QL0pP4rr6gxIeQOI5Td9t8n3JFfxKIuQn
         7UiqXqxFGBfn6zDsQMj3IeyONCHvv/LeCy/7bh4NXJIVgVa8SfRyaigoQGj896/oHATg
         3kAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798037035; x=1798641835;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AB58yEqTyw8bviauNtGxxLTN3GE3ukfGWdiodpOQ5FU=;
        b=19XBT7/L42jaCczc26HvFVVSaSMxwAozuaQsPldFYvAg6CQ348UmMGd5RAabuy0mU6
         JlBfLJtg9vqTPqtht3FZ9LY+YapzGm97NW5mYLIEyx81BNEpDSxbmHxQ1f2YAoM08AIG
         m4eC2weWYsPekR5/5hw6YeOZM8PDieVoTj4pMSu6Ynlh9MUdzkn2qOiybQ5MDJUKB0OY
         7vulON9Vow3WgB2NeeNioKtm7YdV3Lk28EGMD7MOwTk447M3nXdAV4wtkg8XlmLedqAB
         gtD3YwFVoySl+TCOEJy3ICuklK2ymu6DCiQBbjmS3XKCgAzLXdlro6kDPUWXaeWhoIHo
         ITZw==
X-Gm-Message-State: AB4q+uE0jTyXzyyxCpejRDCaFAvLZ9IPEroKkqcHpz1dyJvp9FVOpGxs
	OQT0RJ4gOTYhjp3jhghNU98rzrZ61rQjuU0xOvzmzBOU7BgaFu0lQhEo
X-Gm-Gg: AZFdTZcmsPpT8i77vzrlB9MbIwuJLKA5MzO69uhrTCvVX5U3Mctna+YVLGZ1jn8xGkL
	wo2P8jplL1NqLaDfj2c/F4yb5bo769Mdpz160Cb9R4RL0GNhS8kAe7gZ8KspK5Ue1Pu759+RvmU
	qGdiknBASBib7ucE7ljMVTrikhuarAFNa79QnYAOENWSXUZfzJU9tG+gbEOirDILOC+MXRGXh84
	s0Ta+KOtUpGgcxuYCOh3LV86S+6Zm6v9Lk7Apn+vdy4G6cmA/NkkJ6a9TLFNkd+wJXmqhTTMRQP
	+sSdzwbPczAGe+h7lu76pmGZZw0hEjlChfzVs1l1+a+jaK5dTtw7WAT7uWP/r0lFm2mjor4H2e3
	7pW///2R5BgEcN7aZNuVGg3UjFh6YUryzdZcljOoA2T672SMZ0yb6lrzD8L+00R7dNww/CMiQod
	Mzhz9NiUY3J55vCbWzup1lQfx9ywslnh6EcI+3NbYOeaWgwW6yZMIbr7ML+rByMQPIiqQXC7dHG
	IFVrqMri87I5YXiftGTa9D1y1la9WWY8dROGli1UogWKBlz0Y5xJytayHDXkjTBVr/QIt8hTx9b
	kIDvsyP3ZreJv3kz5/48+Vd1rxt9y3AUIPxAgRdm6rHIL4ghVjJ8fLIoU4KBlZG6nnw8ME1NBsX
	7gd7CFGe2r/8h8m1qA8BSPgcSMW9rshY8hfznrKI7GQ==
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id 5b1f17b1804b1-4bdcf85bc2emr104419685e9.4.1798037034408;
        Wed, 23 Dec 2026 06:43:54 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db0c:3a00:19ea:adf5:4104:6806])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm23998327f8f.27.2026.12.23.06.43.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:43:54 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Torstein Eide <torsteine+linux@gmail.com>
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2 1/4] btrfs: raid56: write all data sectors to the dev-replace target
Date: Wed, 23 Dec 2026 15:43:53 +0100
Message-ID: <20261223144353.1074011-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-btrfs-raid56-replace-parity-v2-1-d994f401eff9@gmail.com>
References: <20261223-btrfs-raid56-replace-parity-v2-1-d994f401eff9@gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Torstein,

thanks for splitting this up and for the cleanup.

I found a problem in this patch, and it is in my part. With "replace -r"
it can overwrite good data on the target.

If the source has silent corruption in a NODATASUM file, "replace -r"
rebuilds the sector from the other devices, so the target gets the
correct data. A later sub-stripe write to the same vertical stripe reads
the corrupted sector from the source. With this patch, that sector is
now also sent to the target and replaces the good copy.

I tested this in a VM with RAID5 on 3 devices: corrupt 64K of the file
on the source, start "replace -r", wait until the stripe is copied, then
write three 4K blocks to the other data stripe while the replace is
still running. Wrong 4K blocks in the file after the replace, the same
in 3 of 3 runs:

                                  for-next   with v2
  all devices present                 0          3
  target missing                      3          3
  other data device missing           3          3
  parity device missing               0          3

So for-next is not correct here either, as P is calculated from the
corrupted sector. But the good data is still on the target.

Please do not merge this patch as it is. I am working on a fix and will
send it to you once it is tested.

Thanks,
Christoph
