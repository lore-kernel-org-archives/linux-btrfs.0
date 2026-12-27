Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411836;
	b=KntSNWhpSTGmx8RvDcb6TEa4Y/3/aqvkI97nDm2sdgOOyJA5/q2ikEgi4xYftxsSov7q
	 AY7nxDYVZIGNutR35nG31ZWBh76UQ3AqtauUkRRg+5FmEvSKANmAbVGCNeWcBCQSih3MT
	 XztfsTmHzkRmt3TBDGWvKn7FXcFgQzcc/RruPEa03ZOKQu4FEU0j0FQ/3sfJSQj9RYz9Y
	 iS1CqyyFrUeO/C7C2q+UBzR93xK99agtVaxpkpAhmELo5osKI+C4QM+ZEMS6/uplhpokU
	 cHpHOCuHfuUEcMo3bCYDdOQbGjz6gaK5sYK3Kr3wHyZYhfLj/F5q9VFxp9bD/9Xk6Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OfOzqkof8a+0gtCFU9DPX+ebgfkc0+bnLddq/Zu4C8s=;
	b=fc21OSQ66ujTyurFcbr3Ie3FPMJ3BE/zwJmD2sqPk/bsPZYzl6QVGDMmgyho0fK/4UOk
	 9K4bmvh9bKzdF+VXTcvClmO4RpbNZ+AzQvdMnGQFlEE1LTwv//k90gnMv0HWGGJJVUxnO
	 HF5yaQ76xMblvSX55mJfFYpkdiFW8xNiZF1rC1ifkGeZM/IM9TRaqDDqAuDlEt+sGirQx
	 8lF7vWhkxvGVgALo1SVdEW6bFyumiGYlfUWKU4S59fEoWBPcaRO37Jq+XJ+D3cjJFkxqz
	 /A6oPoe2i8TBO71HFn47bFo5lP8JGoj7jYrqy2mH+r6BL9re49X3iVBYzwVZCvVS9Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EWF0ukKr;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B04606A31F
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 22:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B04606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EWF0ukKr
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c56c646b924so645620266b.3
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 14:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798411834; x=1799016634; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OfOzqkof8a+0gtCFU9DPX+ebgfkc0+bnLddq/Zu4C8s=;
        b=EWF0ukKrNnzt9u2TCJluqVeol/kj/PVLIuqdPglZ3AL6tluOGf1aL7B8bydM3mXE/Q
         SyO2hjplLGrVfXRA78P3WA8LJxdVYygFUZsse1H3YXu8CsivsDlMev/LjfmwM+n3O6xb
         g0SQTExF/NPYoo1j8IdSEiiKtyWFBFzDvyXFzLi076BdKi8Hlrt8fGBKYPnTlwhRIbaL
         jrfneE5Z5BIg7AxTnt5t7wdB/46FdaDTmPgGtHZBgEoWpnCz41u8vl/V6R/hZasTy34K
         hqSSXW/1z157JZt7pG0W6ErC906pxeofhp7MvYfsLLLiqY71WzkgZhe8Ejd1XStOu+PC
         WQWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411834; x=1799016634;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OfOzqkof8a+0gtCFU9DPX+ebgfkc0+bnLddq/Zu4C8s=;
        b=rt7gXdTPw25v3GCWR2XpgDkvlX9MMe8UPcRBv2xpqAYvuTkzr0jYTIGKFzUQYrWB8y
         ihxIrY0VQ4ovbexXxhAJldI2Qail9nobybd1KxxDMnyOh3TbA9awtxQIkta7iLLO6wGC
         l9dL9ZWosv4eSoNhmjfDDQuA1buDkAulU3exaNMFIGs9Y2+GSF3mP5fTxO+7dkK6Bp+Q
         EaVUQ7Q5g1H+HK48ukYyFOUmL73OU7/vVO5+oI/hQIl3toThYC/l8ogKzhCfP95mtljv
         5vKSQLg4juJ4gYjALWaLEtaLIOKPB4Z9fQew/8wEhHyOUUhnVmoWZCJI4rnLHh7fh2qE
         /8XA==
X-Gm-Message-State: AB4q+uHcpL3ISNis78K5DymK5Mkj5dLrOlMMrJo4vfbTwIiFbofgSHI/
	darW5FDPX63koCXqvnodnQYtPVEk55IjMBfdWgsfxP3IjYXXtiXn5jY9srsWQ+oUTqU=
X-Gm-Gg: AZFdTZdRduSt0fgL8jTPrG25lyi7tw/A9AonWyqY2psRctGmTfnc3ZDIK0+YbAUNiBm
	TtuINd8uqexhdMM9GkRb4S5ADflJNuxJwI9Ktb1smhFYl/25nB0hMQVm2wKqjXDRdnYfRWo4bfF
	bE8eCFFUggD5qS8EeHhFSozsxkphoocCUrCZBDpcojXCMizG1DFQXr252E8EdUYnGzxcSsnSy1q
	JDgdDsgSu8iWu97EFLOm7N4ftOEBe2vdVqXHVTJ+xsxJ98Q0wDBdO21ZlgRQYT9zZH5YejD7RlZ
	ftW/WNtwaSFTnkgTrngS4Y97c8tCPZ6t63Ud2c4+tbVjnzNAOA8ECO/R7leEMvKe6wyYWGk6/pC
	ke2IUIP+IpnXnaLN1wWs6msFrk27AY9bbbOPkWCO9jSd5KYboxdssUhUIpCMLRqYVlTlKibYc0v
	TIhiMFkB+I/h3ls/NAAf+OIKFuqBeoqVj8eg1pY+ruAAJq6HnTOOF3KIB0QtYwKxEi+NaSoydkW
	CFa/sK4+RmhzwjNHznL1ICeK5iO7GiQwaaqOl8s0eV/j3iu7NuwSKI5EziCKwFzDfyJBMmZeHTt
	UXXtW6w8CiuIjxc93rPv8aTzMm49SXlZkK+dnZXriwJrivhBdulLnUj6bOtrTdmQ
X-Received: by 2002:a17:907:cd07:b0:c53:8d44:8acf with SMTP id a640c23a62f3a-c59ea81665amr1049789466b.27.1798411834033;
        Sun, 27 Dec 2026 14:50:34 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246258b96sm18604728b3a.29.2026.12.27.14.50.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 14:50:33 -0800 (PST)
Message-ID: <af63478d-2672-4b04-813d-c839eb936a7a@suse.com>
Date: Mon, 28 Dec 2026 09:20:27 +1030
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
Subject: Re: [PATCH] btrfs: scrub: do not use a wrong rebuild for readable
 sectors
To: Christoph Berliner <caberliner@gmail.com>,
 Torstein Eide <torsteine+linux@gmail.com>
Cc: linux-btrfs@vger.kernel.org
References: <c27380c0-4aa8-411c-a102-d29de01dffbd@suse.com>
 <20261227212921.1898695-1-caberliner@gmail.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261227212921.1898695-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/28 07:59, Christoph Berliner 写道:
> Hi Qu,
> 
> you are right, your case is fine. The problem is when the device with the
> parity is replaced. Sorry, that was not clear.

Well, that's is not correct either.

I missed one thing, we do not write back the free sector back to the 
replace target:

                    Vertical 0
  Data stripe 0     0xff (csums)
  Data stripe 1     0xaa (free)   << Replace source
  Parity            0x66

  Replace target    0x99  <<< The 0x99 is not written back to target.

This also means, the root problem is not really choosing which source, 
but replace of RAID56 doesn't really writeback every block in the 
vertical stripe, even if it's free or not.

In fact, if the vertical sector 0 at stripe 1 is not free, but a 
NODATASUM one, at least this particular case will be addressed.

Thankfully Torstein's "btrfs: raid56: write all data sectors to the 
dev-replace target" is going to address this particular problem.

> 
> With your numbers, and one unreadable sector in vertical 0 of data stripe 1:
> 
>                     Vertical 0         Vertical 1
>   Data stripe 0     0xff (csum)        0xff (csum)
>   Data stripe 1     unreadable (csum)  0xaa (free)
>   Parity            0x55               0x66 (should be 0x55)  << Replace source
> 
> To calculate the new parity, scrub reads both data stripes. The 64K read of
> data stripe 1 fails because of vertical 0, so vertical 1 is marked as failed
> too. It has no csum, so this error is never cleared, even if a later read
> works. All mirrors are tried, and the last one is used, which is a rebuild:

Again, this can be more or less addressed by Torstein's patch.

When reading data stripe 1, we rebuild the full D1 stripe from D0 + P , 
covering D1V1 sector, with new content 0x99, matching the Parity.
And since V1 has an extent at D0V1, the full stripe needs to be written 
back, before scrubbing the parity stripe.

I really think you two should coordinate as you're both working on the 
RAID56 + replace field now.

Thanks,
Qu


> 
>   0xff ^ 0x66 = 0x99
> 
> The new parity is then
> 
>   0xff ^ 0x99 = 0x66
> 
> So the replace writes the wrong parity again, and reports success. But data
> stripe 1 still has 0xaa on disk. If the device of data stripe 0 fails later:
> 
>   0xaa ^ 0x66 = 0xcc, csum error
> 
> Without the unreadable sector, replace writes the correct 0x55. With the
> patch it does so here too.
> 
> This simpler script does exactly that, and prints the bytes of vertical 1:
> 
>    before: data 0 ff data 1 aa parity 66
>    after:  data 0 ff data 1 aa parity 66
>    cat: /mnt/file: Input/output error
> 
> With the patch:
> 
>    before: data 0 ff data 1 aa parity 66
>    after:  data 0 ff data 1 aa parity 55
>    good
> 
> #!/bin/bash
> # $1-$3: RAID5, $4: replace target, all blank, 4K blocks
> # where <logical> <mirror>: print "<physical> <device>"
> where() { btrfs-map-logical -l $1 $dev1 | awk -v m=$2 '$2 == m { print $6, $8; exit }'; }
> # byte <device> <offset>: print one byte
> byte() { od -An -tx1 -N1 -j$2 $1; }
> 
> dev1=$1
> mkfs.btrfs -q -f -d raid5 -m raid1 $1 $2 $3
> mount $1 /mnt
> xfs_io -f -c "pwrite -q -S 0xff 0 64k" -c fsync /mnt/file    # data stripe 0
> xfs_io -f -c "pwrite -q -S 0xaa 0 4k" -c fsync /mnt/small    # data stripe 1, vertical 0
> xfs_io -f -c "pwrite -q -S 0xaa 0 60k" -c fsync /mnt/free    # data stripe 1, the rest
> start=$(filefrag -v /mnt/file | awk '$1 == "0:" { print $4 * 4096 }')
> rm /mnt/free
> umount /mnt
> 
> read p0 d0 <<< "$(where $start 1)"
> read p1 d1 <<< "$(where $((start + 65536)) 1)"
> read pp dp <<< "$(where $start 2)"
> 
> # Vertical 1: wrong parity, 0x66 and not 0x55
> xfs_io -c "pwrite -q -S 0x66 $((pp + 4096)) 4k" -c fsync $dp
> echo "before: data 0$(byte $d0 $((p0 + 4096))) data 1$(byte $d1 $((p1 + 4096))) parity$(byte $dp $((pp + 4096)))"
> 
> # Vertical 0: data stripe 1 cannot be read
> dmsetup create dust --table "0 $(blockdev --getsz $d1) dust $d1 0 4096"
> dmsetup message dust 0 addbadblock $((p1 / 4096))
> dmsetup message dust 0 enable
> udevadm settle
> btrfs device scan --forget
> 
> # Replace the device with the parity
> mount -o device=/dev/mapper/dust,device=$dp $d0 /mnt
> btrfs replace start -B -f $dp $4 /mnt
> umount /mnt
> dmsetup remove dust
> echo "after:  data 0$(byte $d0 $((p0 + 4096))) data 1$(byte $d1 $((p1 + 4096))) parity$(byte $4 $((pp + 4096)))"
> 
> # Lose data stripe 0
> wipefs -q -a $d0
> btrfs device scan --forget
> mount -o ro,degraded,device=$4 $d1 /mnt
> cat /mnt/file > /dev/null && echo good
> umount /mnt
> 
> Thanks,
> Christoph

