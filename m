Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040695;
	b=Qhk9mQwf08mA5kevEr3V8o2DpRvG7F1z7Z7B8q2GyEno63Pw5V6KJ64dilXrCyitsqEm
	 StH9AuXiOVVvfDTvdZG7Eq6ezXIXs1CLFYiQdB35Yldn3ZunsFeRDb07odLi2DQAkba7d
	 hVUrFUOSyS15XcSvnQGnoyXNLOgYMUu6Q60edzmHu5Bdz+oVZu/utRSnQYlHu/rRa7uKR
	 wglwLkx/AexMFpgAdmfZrgeKDsQHkZuXt2QTEj6kBkI/9UtVHhQJ5dteohLtdtTCPDNsL
	 0KMBKynw8zszK804VfpiFrggr02pCE8EFqQXEDXKK2VBHrqWgcPDgZTLBHR7LWa32AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Reply-To:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=adDdXeK+oX9os08gZ3ER47Yaen0/jZ0gW6dzPcZMnAI=;
	b=cjkUEElqR/bnrFaBoVUgjgXY2WOEXe5z4IduR9K25ClcZRvPulvqUHDjIP+oMFyDtqih
	 YmXNsF1IMEaA4Q6ecHJQcrZllCGkldqzEIL0F0NQ4vZcL+6pJc4KypPk8Kg5xLSV6zq2T
	 afXio0CTRfygtwD5PHPDC2cY/HLB5APkxRehGdW8lpIogPFmn+jyDXBj60TZPksqQfNzM
	 8kOLbWYbUmwaTVUPig1OgHVYQSsEKMF3w1X/TMzHeJebhZ+Bw8muK+NgLFpEfPdJl1Isz
	 2vPN+gdRIGj5sbBCR4hPv4JHoUidtl1b5HHT303+fFvgl+CDGmBDHfbxcVgedO2CGPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IFOfG/Kk";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E36606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 15:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFOfG/Kk
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c599d98db65so264120066b.1
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 07:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798040693; x=1798645493; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=adDdXeK+oX9os08gZ3ER47Yaen0/jZ0gW6dzPcZMnAI=;
        b=IFOfG/KkVKVpCfIpCJr9qp6V7XyDBQP/F9dfO+XjQOrPBu0ubELdJoQx1VsBGxXAdN
         7A4U9xPh8Z3miX+6iuQURUysibiLHyJVK+fwdRe8aQrtjIbVEh17E5tQiDAVi/3ZMslS
         Zo0QEWkHkwL1aCV6zZjpcTRjVc08TsC/uoiu8VmmQYaeiN94IDMsIzAW0jkBQGR7ZTs9
         iA6Otj5Iqhcb4mWa+Er9vVQP/cVgrVe9Tn6d0ld3sFY1xQVHB31/KgQu3m6Nq9TwaIRP
         uBsR7AKZE/B0WmdfRa91/2I/MAnUYMSm5iQTIhoEAM/mb9o2mvZ6gtUaKqqfZJhXL1hm
         0SRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040693; x=1798645493;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:sender:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=adDdXeK+oX9os08gZ3ER47Yaen0/jZ0gW6dzPcZMnAI=;
        b=S4MtqdiNrIUcUmsCavbjLgD0HuyJuEteYG/Jv0MNpZq1t6i2i+WRZa/WcDfQ5hvkvC
         ZScBm3KUH310jQFB85w0fhReT9rCGbYLE/58245C8aQ2BovlCMu0LtGAd6TUbMz5ihkE
         u+o1Y4IMlKVRqj0VRZuoCti4bQ3Jkq7ja7fMQJ5pKYpEtTMCR90Hxz0i0zQEkaku0GL3
         jIDJsp4uozN/WOpf0DgyJD1xu0FxPOeMq4oMlW6Z4eOxZWj2sNHU/4iDoWmAVkBnqImo
         4JAW+vu1nu6j2vEZVRUW9X4NsTk2nuIy+Y7upzlkRwy20ABUM0OHuFzphXL1qTKR5z2A
         /yMA==
X-Gm-Message-State: AB4q+uFa0hb4oe9aGLxw2clMYFHZd1rGPzewzImEWCrBddNjKl7nQZjL
	wtjm/0fW32u9wCLazA0b0xaGybCXbxIwsoauHx5wsfogQSccYx3LMPxjVTPscb43
X-Gm-Gg: AZFdTZfsHugSCbPJke+4QdWqctwto4RbtkBBFZM8IYBUcRHSbbsBxYfhn7WQHBhlpfw
	YWYXMFudol7UNfj1RmFmua5pbJtDs3tRonK81+ZgCVYM2K4lW0H15KbSM9F59nPZqOCyoJY2XMA
	No6QvUubgn9yNLhmRZP+IeH6kZKo1WydpV8o55e3reXRepx8xziQyPady3vlqKgA77Pcg+X1bWJ
	PnQdMwYD7b9kvz1edakWRZk8s9sLmE6yQvsyHaXsblKZtkdvvtC/Vs+pQJB+jPbFJue4KBE+JvB
	zMWguhRCPD6wux3ONDE1ulfXkzmVwSiQXSAncvajoga3tzMRf79kP7OLaqO0BIYFAIB8Whn3ETR
	mB9gFDNxqvTpfTzLvrY4NEaA8DhslOZZVyJVmERU61JK37DyqDxKaZdoFSy9VK6n60xJQ2YlxLs
	vq2DV5ZLozURKA39RK+JirUwPUYfk35xT1NSm0HAmRQEWDq6lauquz/H3W3dE+Piryatd4N4E1R
	PV++YfKD19IGHZ4MBNfqQl198A1tBt5ZY9jABa7uYfpYiMVS94fSlYwFMlH43sAdUT/cN0MvJ3p
	dXk5mKFbi5r6Ere3AyuREWBAVoymVvJuRL2wwyWa2/eahMYem6ZkLF+J6U2ioEiXig4ahPC8Lo/
	UZLnk5WdDoidEXdE1+08vpw==
X-Received: by 2002:a17:907:3f28:b0:c55:49ea:20e3 with SMTP id a640c23a62f3a-c59ea81621emr416507766b.25.1798040693100;
        Wed, 23 Dec 2026 07:44:53 -0800 (PST)
Received: from ?IPV6:2a01:799:8a6:bc00:ee43:68e9:fb9b:99? ([2a01:799:8a6:bc00:ee43:68e9:fb9b:99])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f2c9dsm331663266b.32.2026.12.23.07.44.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 07:44:52 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
Message-ID: <d1c36e74-c13f-46cd-921a-3ab6c69d1064@gmail.com>
Date: Wed, 23 Dec 2026 16:44:44 +0100
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: torsteine+linux@gmail.com
Subject: Re: [PATCH v2 1/4] btrfs: raid56: write all data sectors to the
 dev-replace target
To: Christoph Berliner <caberliner@gmail.com>
Cc: linux-btrfs@vger.kernel.org, Qu Wenruo <wqu@suse.com>,
 David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
References: <20261223-btrfs-raid56-replace-parity-v2-1-d994f401eff9@gmail.com>
 <20261223144353.1074011-1-caberliner@gmail.com>
Content-Language: en-US
From: Torstein Eide <torsteine+linux@gmail.com>
In-Reply-To: <20261223144353.1074011-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Den 23.12.2026 15:43, skrev Christoph Berliner:
> Hi Torstein,
> 
> thanks for splitting this up and for the cleanup.
> 
> I found a problem in this patch, and it is in my part. With "replace -r"
> it can overwrite good data on the target.
> 
> If the source has silent corruption in a NODATASUM file, "replace -r"
> rebuilds the sector from the other devices, so the target gets the
> correct data. A later sub-stripe write to the same vertical stripe reads
> the corrupted sector from the source. With this patch, that sector is
> now also sent to the target and replaces the good copy.
> 
> I tested this in a VM with RAID5 on 3 devices: corrupt 64K of the file
> on the source, start "replace -r", wait until the stripe is copied, then
> write three 4K blocks to the other data stripe while the replace is
> still running. Wrong 4K blocks in the file after the replace, the same
> in 3 of 3 runs:
> 
>                                    for-next   with v2
>    all devices present                 0          3
>    target missing                      3          3
>    other data device missing           3          3
>    parity device missing               0          3
> 
> So for-next is not correct here either, as P is calculated from the
> corrupted sector. But the good data is still on the target.
> 
> Please do not merge this patch as it is. I am working on a fix and will
> send it to you once it is tested.
> 
> Thanks,
> Christoph

Ok, I will wait and include the fix from also 
https://sashiko.dev/#/patchset/20261223-btrfs-raid56-replace-parity-v2-0-d994f401eff9%40gmail.com
