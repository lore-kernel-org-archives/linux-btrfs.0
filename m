Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244875;
	b=XYWUNxKkS0cDzIXGVvoPFfXpdJkSdxQRwtUqF+OB4zp1RMsJJWXsHmpZr+NbYl4MsYQi
	 nl6DQb+43VUvxJvdWPmQydU8RzlV4XYBiG8sRt3n8U6/g4ArsvqLXDXjYRZV+kbyReWdg
	 zqO18w3zpUYWouZ2E0SIZxhY+rNp5lmm7/YNglzs3tvcHt3ltEXD6qD2LFJouHpbhq5NE
	 P7pgRoFNHv0Cx6XN++KXbSotkK33PD0zMblEt0UiF3/iXWCvYr1nBc0yhVfxgZ9iQ3A2B
	 tMoJPjcYgTscWWGK2No/5T/qGaDSgZwVo6025p6baPKHa729qWSi8yhpcIW8krutizQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZIzXgzQbn4ZwBhPh9QBEOQqEk8kEatLJJghY+Ubm6qI=;
	b=sUX1f0xaqJKDZp9Svqboqtpx+z1swhniYyrSMSR528BGhvgV9WIVzNHtc9xsotgKxwCh
	 ZliyhldyotkFo3TfYzUPgByZmkXHXIKEffNdz0qfvW0PWXkpGDVzUdepBg2w8M2gETxqR
	 wzFupIcVH/kKOpUgYjXMFJ2/gOOR5PqEw4kIGxxsueUbFP2MjtM/erRzJS1c6IuFqqzvD
	 gmhVrnbo6zHEfNyGnVO/fbzrXT7TK+hokyVcGxGiTcSwxJtBvx3B17xJleCyYpVxkDXpr
	 v0sIKD4/aeEP3fF+gfmf4xm8jjzlmcGK6YY4WCepnCdinjwx/V7ghYyVHNy5MQKQhyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CD0KBoQb;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93611606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 20:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93611606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CD0KBoQb
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso431128a12.0
        for <linux-btrfs@vger.kernel.org>; Wed, 02 Dec 2026 12:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796244873; x=1796849673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZIzXgzQbn4ZwBhPh9QBEOQqEk8kEatLJJghY+Ubm6qI=;
        b=CD0KBoQbVcZw3Rwzq7PRdEfb8HplH5fu+57NWDQU7BVBOxTvZ/MnENHm9D2wBeLfuE
         hx76esVq+3UmrcaAudBtl3WcsYO5AfVc6hPOrrxhE+oHrlcGxehTz1VBdGgDwz3ksp+L
         yfPILFk4lAHJp21syabzrMOdc8QeuMITNbGUC1jLj3vzPnj8aT3o5SAsE4kzrGxpck7D
         Rn+GLRXaFhXPZaPE4hzAQ6e8LjEykt/2WKXA/Y0xSPj1GzB/iDCGhaMVYhgHULbcCGaP
         Z0+KfXgjVJ3fZitkkg+h0coqeLmkVpeqxoL83CwnDdBR5xCzL5K0YAi1FZeIYOd3cqdp
         MSGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244873; x=1796849673;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZIzXgzQbn4ZwBhPh9QBEOQqEk8kEatLJJghY+Ubm6qI=;
        b=Uke6lt4k+bhCwogFYQZsYyRBS/w5OOXmT2LLsVjnza7mRa4gKJnk/qNGDWpYZ8hhBA
         ODBI2CZVSZkJ6uy7lQe/zL+Xz63FtZFZugwMyd3F6B8Ms9ho8cS21WxT1lLwcdXdm5+w
         69ATuzKv7GCFciMdpaWqCv9fCSsLg/R+UCYDKOieYRX5Ksk5I9VWRUfKzqvaBvXCZo51
         561dQYaw69aIKBOjsHdh5fdLr1T4d/GI65I1iOOgUD8qyNPvGcQS/4CXI8kkQ9gX+Wyl
         O1zyW7q8staECBEgY28GZGPI3GPMF7lzpKON0byQMaP7jWgGMwcXPmSuFPNykMzSpT4U
         TYaQ==
X-Gm-Message-State: APuU4Z+6o9GLVlD+bKueagO5yRuugdZHigmY66yJOYYn8ZYIecgY9/my
	seYXP3C/6K9ZMFHWXIdKNPXcN68yrNfmQAXcXSawdNcoblpk4yn6W7Bq+VC1x6MgFmSi1yxRoIg
	/dS4bVrQ=
X-Gm-Gg: AZFdTZdytXoev2rvaZE/5eiDBOc1wysd1RffHDaYwz4s9Hy9HcoEa8fmroHPzpg9Qkl
	DCgWozOqKtbgqKB0v8suZHY20W4POvKh0rVuVkptKLwo6I0KQpyGP97SygMBLpWFd+T7yFiHdMM
	q+LZoceRBa/1bjcKIPiuH9g46CgBp38P8m2yEgyrB5mlsT+hwhXbqCDgMBwlO0/h0Pbyr+IZ5YJ
	kkoc2whq4CNE+CxHDoJnAQKA7zqdOemtlhKmPiNwi75X3KrgKFxkgHITfQBuVow3aa2gL2UcQYE
	ZzOdVV+D+mepQ4QbILWpihhOjhvKKDufbXOEooDobXy1r7heN9lskIpm4B6voVoGFt5kfjiiqCh
	zrcsx/mt91oRZhOEfflLuXLU5jAhzcw/kXLNfr7ZMwbnJ8IUWIe8MXxq7JMUX3T0LMP0s51I2ct
	1SEhl1jnGsSleZPE14HQhU5ix5soJE44Y/3plnOaz8YKFH7ufolObj0lc8cCGbOgghdbM6Peur5
	craRsmEQc2cGxHmRU7M6q19UWat3XolAiJrpBFO90LXHwgAvGmoVVHlAMfzzYpMqUdVmW6cGZeH
	J94NfuJd6CASgRoDjNOV
X-Received: by 2002:a17:907:7b94:b0:c51:cd1:565f with SMTP id a640c23a62f3a-c51317e3519mr3444020266b.11.1796244872828;
        Wed, 02 Dec 2026 12:54:32 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm764785a91.6.2026.12.02.12.54.30
        for <linux-btrfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 12:54:31 -0800 (PST)
Message-ID: <4525fae4-e95e-48a6-ac66-52c31b4f195f@suse.com>
Date: Thu, 3 Dec 2026 07:24:27 +1030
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
Subject: Re: [PATCH] btrfs: skip the subvol_sem write lock for a no-op
 subvolume flags change
To: linux-btrfs@vger.kernel.org
References: <20261202-btrfs-setflags-noop-read-lock-v1-1-9e2152af7219@gmail.com>
 <bd74c829-5b8f-4396-adb0-2ffa70916060@gmx.com>
 <20261202201018.GA84827@zen.localdomain>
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
In-Reply-To: <20261202201018.GA84827@zen.localdomain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/3 06:40, Boris Burkov 写道:
> On Wed, Dec 02, 2026 at 07:49:48PM +1030, Qu Wenruo wrote:
>>
>>
>> 在 2026/12/2 19:30, Karthick Kumaran via B4 Relay 写道:
>>> From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
>>>
>>> BTRFS_IOC_SUBVOL_SETFLAGS takes fs_info->subvol_sem for write and only then
>>> checks whether the requested read-only state differs from the current one.
>>> Subvolume and snapshot creation hold subvol_sem for read for the whole
>>> operation, which includes flushing delalloc of the snapshot source and
>>> committing a transaction.  So a request that changes nothing, such as
>>> clearing the read-only flag of a subvolume that is already writable, has to
>>> wait for every snapshot creation in progress.  While it waits, new readers
>>> queue behind it, so new subvolume and snapshot creations are blocked too.
>>>
>>> Tools that make sure a subvolume is writable before they use it issue such
>>> no-op requests routinely, and on hosts that create snapshots all the time
>>> they stall for the duration of a transaction commit.
>>>
>>> Check the flag with subvol_sem held for read first, the same way
>>> BTRFS_IOC_SUBVOL_GETFLAGS reads it, and return early if there is nothing to
>>> do.  Otherwise take subvol_sem for write as before.  A read lock can't be
>>> upgraded and the flag may change in between, so keep the existing check
>>> under the write lock.  The early return comes after all the existing
>>> permission and argument checks, so no-op requests fail with the same errors
>>> as before.
>>>
>>> Signed-off-by: Karthick Kumaran <karthickkumaran.asv@gmail.com>
>>> ---
>>>    fs/btrfs/ioctl.c | 15 ++++++++++++++-
>>>    1 file changed, 14 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
>>> index 3de41987b5f5..25f791f8fd93 100644
>>> --- a/fs/btrfs/ioctl.c
>>> +++ b/fs/btrfs/ioctl.c
>>> @@ -1376,9 +1376,22 @@ static noinline int btrfs_ioctl_subvol_setflags(struct file *file,
>>>    		goto out_drop_write;
>>>    	}
>>> +	/*
>>> +	 * Subvolume and snapshot creation hold subvol_sem for read for the
>>> +	 * whole operation, including a transaction commit.  Check for a no-op
>>> +	 * under the read lock first so that such requests neither wait for
>>> +	 * creation to finish nor block new creations behind a queued writer.
>>> +	 */
>>> +	down_read(&fs_info->subvol_sem);
>>> +	if (!!(flags & BTRFS_SUBVOL_RDONLY) == btrfs_root_readonly(root)) {
>>
>> This means the later check is duplicated.
>>
>> Furthermore, this makes the code less robust, if in the future we are adding
>> a new flag, this check will easily cause bugs by skipping the new flag
>> handling.
> 
> I agree, it does look a bit fragile now. There was already the coupling
> between
> 
> if (flags & ~BTRFS_SUBVOL_RDONLY) {
>          ret = -EOPNOTSUPP;
>          goto out_drop_write;
> }
> 
> and
> 
> if (!!(flags & BTRFS_SUBVOL_RDONLY) == btrfs_root_readonly(root))
> 
> and this only intensifies it.
> 
> I think to improve this we should add a bitmask of supported flags and
> or a static helper that encodes the checking/locking logic. What do you
> think?

I think a dedicated helper making sure no bit (better with MASK) is 
changed is better.

> 
>>
>> I doubt if this the "optimization" is really that important.
>>
> 
> Sorry for the lack of an introduction, but Karthick is working on the
> Meta btrfs team. And we do have cases in production where a container
> orchestration system is in fact seeing this as a contention between
> container startup and teardown but most of them are no-ops on setflags.

OK, so this is a real optimization.

With a dedicated helper making sure no bit is changed, I'm totally fine 
with the kernel optimization.

Thanks,
Qu

> 
> What motivated this was the affected system adding a userspace
> workaround to do getflags then setflags.
> 
> If this is not worth it, that's OK, we can just leave it as a userspace
> workaround, just figured it was simple enough we could improve it in the
> kernel as well.
> 
> Thanks,
> Boris
> 
>>> +		up_read(&fs_info->subvol_sem);
>>> +		goto out_drop_write;
>>> +	}
>>> +	up_read(&fs_info->subvol_sem);
>>> +
>>>    	down_write(&fs_info->subvol_sem);
>>> -	/* nothing to do */
>>> +	/* The flag may have changed while subvol_sem was not held, recheck. */
>>>    	if (!!(flags & BTRFS_SUBVOL_RDONLY) == btrfs_root_readonly(root))
>>>    		goto out_drop_sem;
>>>
>>> ---
>>> base-commit: 14bf1d1d36414abf5f7f5b8e69a1810617c5f22f
>>> change-id: 20261202-btrfs-setflags-noop-read-lock-ece18e944d35
>>>
>>> Best regards,
>>
> 

