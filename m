Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402940;
	b=zlSUXeASbmt2ZOhFig6MLvwBtM+c8g+cmxVOd97Lqd4ZOnSHeedOACWvsdwtqVD9u0BM
	 gUKgfin684AvAP7NiV+N7yFWhQVjBpgVwCEhs+YL6AErR1UUtWKbnRP3mINu5O2MWoSo+
	 jxhAN2Z6NPSDadTOh//zQw3y9Jxi/T7cboQiQ91b+FOYUi3EowolX2C7ZrECNdBozyiWH
	 G20W0CIHcoXBXd9aGJTEV05BEVP1e61MCEgNPlN4+11CO3JgHYMSLRKD4GqSncJVDV0yK
	 HPkUynGIdi2EZiJAmHHaRgfU35cQeLdYSUHHT6Wj+dmO7uYywlw4dAY9vN8YTj+Gz6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2WCJPEW/3a0VaLSywTtBMeWNppOouezugMgGILY1EwE=;
	b=MnRe8A9clnH+QLaZDbXXQ8YTCSkKoWoFeSpt473DbinkcNAOWE6uEAoEYo3/IDkaE2Nb
	 hVaero6d06xb/AEvzZjGSTUva8BSPDy7qhh2OuqMx/9hkKL2kmQ1O/epvPO/dRiSx21qq
	 pWRBiPcoLf6BxvtH7k2XENP80OlvYpIqQ+3sVt/NTQ1B2zeFl57SdcCGgBsOx/sr8j8Ft
	 8ExpJq2YfXYseFbhLYKr2fLtxMoGugdhrRT/IfwiI2bdqOENu7rFGSnsAAeRSnMvhMrh0
	 soOCEmUANGfH8LsWH48M45vXe+7X2WJkwiSL2MOJf+2EjRKIeVRh+MGpyWR9Mchxn7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="RtP993/y";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF43606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 20:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DF43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RtP993/y
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so38908465e9.3
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 12:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798402938; x=1799007738; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2WCJPEW/3a0VaLSywTtBMeWNppOouezugMgGILY1EwE=;
        b=RtP993/yBW2HhOlzZKQR3ellAzebV6/CtPlE8fs5rjDCFykxFvhK/EV3E0TllsIgGh
         5tRf4G4dSVYwK4FRPScuwMKoPMxvu1sfkzNbT6JdIe1IP6UW91eyRNEPiQ+12I5XKPlr
         opgaPpVExpLNxDNT9QycmpgBgOWaOyefLCWY+I9Gok4SGT41bpmcsjHlMpzHZ/CDw1kJ
         33A1optDHJSHK8E3+BTYAJmi8kcfDToTwMx+N+Yx+uQg0qBj/JcJ2LGKsJBqSybgihzD
         Ig0jdfIVee5ecQsmsHN9/gi6gFUe+OW8jQQtWvmOkrXId/4o6Zz6R1ldPuoN2bo00eRQ
         ps3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402938; x=1799007738;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2WCJPEW/3a0VaLSywTtBMeWNppOouezugMgGILY1EwE=;
        b=ddtxiFm1qehObnhyq8PbJLOoNL2oYaC/IGkwEGzWudJ569nw36hP5Nvf1hxsFYWT07
         B0jRV7SWKegSaZ/KQHKsQZ0p3uBtjvIhzOVlH4dWHRCaa5/rtOMNLB2nsSZPB8azxQbB
         fK+RC8b4YBpKPGUR37wATu6FqrCA5uzUjAJWFq0ML4eWKs1N+OaE1qEjq9NXXSK/DL0f
         u5ZHiSsaXnJbNWu/L0u4mOFhWdWW3WfsXhdzs0N2ZtwhiAzrglWjDDYQTEcZ2MY4p38/
         Fn2/2UVs7kGapxrWwG7A0Fj6nVRyfcc2GXJmURiqX8hdWx40+LavYdLKEzZ9z4mDN/Fn
         mF7A==
X-Forwarded-Encrypted: i=1; AL+hErGDrV2nRLs3kmqUDPYevl+7nKPvnLgVnXsXz79sgYWL5T+0Rfy+f6s2jdwXFsZtc+uu+RdutxyW9MGnvA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWCXNBNiis/GQ0hMtyHVMa6Y59Hw8HHOXT5tQzg99z4cGxLk6h
	K9HL6h77PYZUDLAUj8BxuOc2d/L+oR835xlKhZXfY8TaKz5mGNIc/q3CQBa1F+gA/3/XqTEWiIo
	ZocD/j/MrcA==
X-Gm-Gg: AZFdTZdc6hqCwBsMCfPNa83gSb2RvjW7yNZK001LC1/B5wZNWLOYW8a69keFvKC1wWw
	8pXq98aY3JksW71/1H4NpA2S9Bh7CUuIQbSKShcNrKZ8/nMzK7jhmY470+nRzXG+qwlzhA2M42L
	pIF1v4x/XNptvFBwhJXAkssFckx1e6k3LgsN4g8eNA0SFkr9+giheqYTlciwX9oddM5du4Ene3d
	n9i5MZvr1w5M+/Uj6oYvFZzoy1nTglGZyJKZ5Lkbm5yvbsZfcXMLiA6n/0l/qG3e1BhGAe+eH3C
	9f9EuEPhuhYW4Xn2tMGIX00lIorBeynHJ8dcmRQylDSJc3cQSIr9w3P+TzoQhc7oa3DD7blIsPU
	5xxVnWdkhe8kummMvO+ReU6FR10yD/lXptvDjd5HwQsOo5ejeGjKxK4Sog24HiSWM8wn6m/zrWC
	vyqQ6YWPvjdyRrSFJ43q6wFDaffp3QnVK21ZxWQ0dKEjbBbG03dVfDzC6taid6DCY0WP+hwpZ0K
	1G87ypOUc0cN5U45p2eFxGvknKPpNM5CsgHXXagT+LOOixrIrIBHKtIWCYhte8ifT0o/o0eGgpx
	osYJmx0PQX6Rk7EdjPvn2PGKzY8godnYA5Z8eiMwYLA=
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id 5b1f17b1804b1-4bdcf8aa30bmr271839595e9.15.1798402938406;
        Sun, 27 Dec 2026 12:22:18 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm136404375ad.56.2026.12.27.12.22.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 12:22:16 -0800 (PST)
Message-ID: <c27380c0-4aa8-411c-a102-d29de01dffbd@suse.com>
Date: Mon, 28 Dec 2026 06:52:09 +1030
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
To: Christoph Berliner <caberliner@gmail.com>, linux-btrfs@vger.kernel.org
References: <20261227145301.1108975-1-caberliner@gmail.com>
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
In-Reply-To: <20261227145301.1108975-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 2026/12/28 01:23, Christoph Berliner 写道:
> The initial read of a scrub stripe is one 64K bio, so a single bad sector
> fails the read of all 16 sectors. scrub_stripe_read_repair_worker() then
> reads all of them from the next mirror, and only goes back to the original
> mirror sector-by-sector if that fails.
> 
> Sectors without a checksum cannot be verified, so whatever the next mirror
> returns is accepted. Sectors without an extent never have their error
> cleared, so all mirrors are tried and the last one is used. For RAID5 and
> RAID6 both the next and the last mirror are rebuilds, which are wrong if
> the parity is wrong. If the device with that parity is replaced, there are
> two problems:
> 
> - Files with checksums are affected if other sectors of the same vertical
>    stripe are free. The wrong rebuild of the free sectors is used to
>    calculate the new parity, so it is wrong as well. The replace reports
>    success, but the files cannot be rebuilt from it if another device fails.

Can you give an example using a better explanation?

E.g. which device is being replaced, and the vertical stripe where there 
is a sector with csums?

 From what you said, I can not easily create a case that the csum data 
can be corrupted:

                    Vertical 0
  Data stripe 0     0xff (csums)
  Data stripe 1     0xaa (free)    << Replace source
  Parity            0x66 (incorrect, should be 0x55)
  Replace target    0x00 (not yet written)

The initial read failed on stripe 1 on other sectors, so it tries the 
next mirror, rebuilt from stripe 0 + P:

                    Vertical 0
  Data stripe 0     0xff (csums)
  Data stripe 1     0xaa (free)   << Replace source
  Parity            0x66
  Replace target    0x99 (different from the old incorrect parity)
                          But will generate the correct 0x66 parity when
                          used with data stripe 0.

As long as the replace is finished, the vertical stripe is still good, 
Parity still matches, and a device lose won't cause problem.

Or did I miss something?


> 
> - For files without checksums, the wrong rebuild is also written back over
>    the 15 sectors which were fine.
> 
> The first one happens with and without -r. The second one is an old
> problem too, but with -r it was hidden, as the data stripes were rebuilt
> right away and not written back. Commit 8d515f556810 ("btrfs: scrub: do
> not rebuild healthy data stripes for replace -r") exposed it there.
> 
> Read the failed sectors without a checksum again one by one, from the
> mirror used by the initial read. Then only the sectors that are really
> unreadable are taken from another mirror. This includes sectors without an
> extent.
> 
> If no failed sector is left after that, the failed read is counted in
> unverified_errors. This does not apply to the data stripes which are read
> to check or replace P/Q, as their errors are not reported there.
> 
> This costs up to 16 more reads for each stripe with a read error, which all
> fail if the device rejects every read. If the initial read was a rebuild,
> each of them is a rebuild too. Metadata and sectors with a checksum are
> handled as before.
> 
> This does not fix free sectors which are really unreadable. The last mirror
> is still used for them, even if it could not be read. For RAID6 that is a
> rebuild from both P and Q, so it is wrong if one of them is wrong, even if
> another mirror was good.
> 
> Fixes: 9ecb5ef543d3 ("btrfs: scrub: introduce the main read repair worker for scrub_stripe")
> Fixes: 8d515f556810 ("btrfs: scrub: do not rebuild healthy data stripes for replace -r")
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>
> ---
> 
> This was patch 1/3 of v1 of the scrub series, and I dropped it as it looked
> like a NODATASUM only problem. It is not: files with checksums can be lost
> too, with and without -r. Sashiko pointed at the free sectors when I checked
> v2, and a test with a read error and a wrong parity confirmed it today.
> 
> In that test 192 of 2880 files with checksums were lost after another device
> failed (3 of 3 runs), and none with this patch.
> 
> 8d515f556810 from the same series also exposed the NODATASUM part for -r, so
> this should go in together with it. The only change to v1 is how
> unverified_errors is counted.
> 
> This script prints BAD without the patch and good with it. With
> "-o nodatasum", count=32 and "replace start -r", the file is already wrong
> before the device is lost.
> 
>    set -e
>    mkfs.btrfs -q -f -d raid5 -m raid1 $dev1 $dev2 $dev3
>    mount $dev1 $mnt
>    # Fill one data stripe, and only the first block of the other one.
>    dd if=/dev/urandom of=$mnt/file bs=4K count=17 status=none
>    sync
>    sum=$(md5sum < $mnt/file)
>    start=$(filefrag -v $mnt/file | awk '$1 == "0:" { print $4 * 4096 }')
>    # map <logical> <mirror>: mirror 1 is the data, mirror 2 the parity.
>    map() {
>    	btrfs-map-logical -l $start -b 131072 $dev1 |
>    		awk -v l=$1 -v m=$2 '$2 == m && $4 == l { print $6, $8; exit }'
>    }
>    read _ data <<< "$(map $start 1)"
>    read phys parity <<< "$(map $start 2)"
>    read bad other <<< "$(map $((start + 65536)) 1)"
>    umount $mnt
> 
>    # Make the parity wrong, except for the first block.
>    dd if=/dev/urandom of=$parity bs=4K seek=$((phys / 4096 + 1)) count=15 \
>    	conv=notrunc,fsync status=none
>    # Make the only used block of the other data stripe unreadable.
>    dmsetup create dust --table \
>    	"0 $(blockdev --getsz $other) dust $other 0 4096"
>    dmsetup message dust 0 addbadblock $((bad / 4096))
>    dmsetup message dust 0 enable
>    udevadm settle
>    btrfs device scan --forget
> 
>    mount -o device=/dev/mapper/dust,device=$parity $data $mnt
>    btrfs replace start -B -f $parity $dev4 $mnt
>    umount $mnt
>    dmsetup remove dust
> 
>    # Now lose the first data stripe, and rebuild it from the new parity.
>    wipefs -q -a $data
>    btrfs device scan --forget
>    mount -o ro,degraded,device=$dev4 $other $mnt
>    [ "$(md5sum < $mnt/file)" = "$sum" ] && echo good || echo BAD
>    umount $mnt
> 
>   fs/btrfs/scrub.c | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 48 insertions(+)
> 
> diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
> index e19e2b30780..aa9b1458612 100644
> --- a/fs/btrfs/scrub.c
> +++ b/fs/btrfs/scrub.c
> @@ -136,6 +136,9 @@ struct scrub_stripe {
>   
>   	u16 mirror_num;
>   
> +	/* The mirror used by the initial read, see scrub_submit_initial_read(). */
> +	u16 initial_read_mirror;
> +
>   	/* Should be stripe_len / sectorsize. */
>   	u16 nr_sectors;
>   
> @@ -330,6 +333,7 @@ struct scrub_error_records {
>   	unsigned int nr_csum_errors;
>   	unsigned int nr_meta_errors;
>   	unsigned int nr_meta_gen_errors;
> +	bool unverified_error;
>   };
>   
>   static void release_scrub_stripe(struct scrub_stripe *stripe)
> @@ -1170,16 +1174,57 @@ static void scrub_stripe_report_errors(struct scrub_ctx *sctx,
>   	sctx->stat.uncorrectable_errors +=
>   		bitmap_weight(&error_bitmap, stripe->nr_sectors);
>   	sctx->stat.corrected_errors += nr_repaired_sectors;
> +	sctx->stat.unverified_errors += errors->unverified_error;
>   	spin_unlock(&sctx->stat_lock);
>   }
>   
>   static void scrub_write_sectors(struct scrub_ctx *sctx, struct scrub_stripe *stripe,
>   				unsigned long write_bitmap, bool dev_replace);
>   
> +/*
> + * Re-read the failed sectors which have no checksum, sector-by-sector and from
> + * the same mirror.
> + *
> + * One bad sector fails the whole read, thus most of the failed sectors may be
> + * fine.  Without a checksum a bad copy or rebuild from another mirror would be
> + * accepted, and overwrite the good sector.  So only use other mirrors for the
> + * sectors which cannot be read.
> + *
> + * This includes sectors without an extent.  RAID56 needs them to calculate P/Q.
> + *
> + * Return true if the initial read failed, but no failed sector is left now.
> + */
> +static bool scrub_reread_nocsum_sectors(struct scrub_stripe *stripe)
> +{
> +	struct btrfs_fs_info *fs_info = stripe->bg->fs_info;
> +	const unsigned long io_error_bitmap = scrub_bitmap_read_io_error(stripe);
> +	int i;
> +
> +	for_each_set_bit(i, &io_error_bitmap, stripe->nr_sectors) {
> +		struct btrfs_bio *bbio;
> +
> +		if (scrub_bitmap_test_bit_is_metadata(stripe, i) ||
> +		    stripe->sectors[i].csum)
> +			continue;
> +
> +		bbio = alloc_scrub_bbio(fs_info, REQ_OP_READ,
> +					stripe->logical +
> +					(i << fs_info->sectorsize_bits),
> +					scrub_repair_read_endio, stripe);
> +		scrub_bio_add_sector(bbio, stripe, i);
> +		scrub_submit_repair_read_bio(stripe, bbio,
> +					     stripe->initial_read_mirror, true);
> +		if (!scrub_bitmap_test_bit_io_error(stripe, i))
> +			scrub_bitmap_clear_bit_error(stripe, i);
> +	}
> +	return io_error_bitmap && scrub_bitmap_empty_io_error(stripe);
> +}
> +
>   /*
>    * The main entrance for all read related scrub work, including:
>    *
>    * - Wait for the initial read to finish
> + * - Re-read failed sectors without a checksum, sector-by-sector
>    * - Verify and locate any bad sectors
>    * - Go through the remaining mirrors and try to read as large blocksize as
>    *   possible
> @@ -1205,6 +1250,7 @@ static void scrub_stripe_read_repair_worker(struct work_struct *work)
>   	ASSERT(stripe->mirror_num >= 1, "stripe->mirror_num=%d", stripe->mirror_num);
>   
>   	wait_scrub_stripe_io(stripe);
> +	errors.unverified_error = scrub_reread_nocsum_sectors(stripe);
>   	scrub_verify_one_stripe(stripe, scrub_bitmap_read_has_extent(stripe));
>   	/* Save the initial failed bitmap for later repair and report usage. */
>   	errors.init_error_bitmap = scrub_bitmap_read_error(stripe);
> @@ -1837,6 +1883,7 @@ static void scrub_submit_extent_sector_read(struct scrub_stripe *stripe, int mir
>   	u64 stripe_len = stripe->stripe_len;
>   	int i;
>   
> +	stripe->initial_read_mirror = mirror;
>   	/* The extra ref is dropped after all bios are submitted. */
>   	scrub_stripe_get_io(stripe);
>   
> @@ -1957,6 +2004,7 @@ static void scrub_submit_initial_read(struct scrub_ctx *sctx,
>   	for (unsigned int cur = 0; cur < nr_sectors; cur++)
>   		scrub_bio_add_sector(bbio, stripe, cur);
>   	scrub_stripe_get_io(stripe);
> +	stripe->initial_read_mirror = mirror;
>   	btrfs_submit_bbio(bbio, mirror);
>   }
>   
> 
> base-commit: bd31419c44f2e448345b959c53f709ae31a42407

