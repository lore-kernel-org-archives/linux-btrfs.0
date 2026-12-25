Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175356;
	b=TygiujqUSmOZ4StTW+aHzyGPecSPMBF0DAlA353MJdoACNyUt3aCrA86hkBqEQuofXkb
	 p7MFCJ+vRu5ZmtYA6HP/DAdz1WZJWW+s+PNuv930N4KvvXGAZqSO2IkNH5SPN6Tc/lwv8
	 rVE5FirpQU2BRTmHYlQEWZ5gcxDhqa0tr0NTgBmyEx5UWxwIW2tC9V3UkYhIIs+nl7xxl
	 2vdj3ckktpOopD11rgpEtdBC9NAmB/4vQ0D/HzFtJDFWp71pz1zgdu9qA0XPMOBRXLusu
	 v9ozabAA9DgpTCIZ/h9KGzOVUzxbBcXJJ1B3/s6GkX4wwrjNGumGKSAmI314DZKB1pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lNSwFu4zme8KqbGEg/DIeOWLs2HUS9IkuUOrr+X36Ak=;
	b=tX4cDQgHcq3rVpuUDIj7pZcmhiEJC6CQjzqDsjFaEMFH52atIntLDGpnDpp1sxesic8R
	 G7tq6/ufn83KmVlhE6PYOZCC9U7MRtrbzM1znGhdP7pk6gYxagkBq+lM+OoXx6vMHtnEk
	 Pbzqzk1RW7EbmbAsNFoLg7z46uVDyRcSEuEE55+nevmQG1xcFiVqNEv+zt2EJrdHrYp7p
	 TBLZPQQKKepRjwDbEfY8IxAF1Ntml3WGui3wswYgsqx+WOCu+p1TF0gJg/Dvhh9CqwSvy
	 dDiFxffuU//UG1CkTBZ2BQRh2+BBCdv5uvQnPJc/dVl+AAa0WevxyrKFjMpxQ5p9RYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIFgYQoE;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C530606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 05:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C530606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIFgYQoE
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c598afac7ebso441945166b.1
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 21:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798175355; x=1798780155; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lNSwFu4zme8KqbGEg/DIeOWLs2HUS9IkuUOrr+X36Ak=;
        b=VIFgYQoEZTLsHujnw5lXi8l2/E4k93+RJxMN0bnrbc1KLYNLC0cyAkboFMZ626zqgd
         ZCRM4ey7Z1PSItYRulWO1sKip0Od6TExmMXSuvV83TIE+nyfGlyZwAoasB2mfAYQAYaN
         J2FJfjtkfoOO4swpmePsDlY7e6DibJz2GiI/91GF9ortZbjR5CUasTn/2QiwhdDEoHKA
         pO9AqBWm/X8HG+TJfwnc0q3MWk84A/uPBemANcc3/JvANsZU6L5a4qVfFHxdREzX/6So
         2q8JyMuOi3/2x0y7df3j47zYsQUGJEoNhpp2Q4lczdbbdrIRGOxwMfSMvZ+4za2u4gCq
         fLcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798175355; x=1798780155;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:sender:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lNSwFu4zme8KqbGEg/DIeOWLs2HUS9IkuUOrr+X36Ak=;
        b=wOVrz8x39BdpX9vniXUC0WSgnEUY3PyKV/v50EjVLuVReoQJX0kMBaXoDF/fMkmlvt
         VeoQLzqXubLL6fF2MawUWk7JAD+6kPapDuTNy7a3Rvp4gATmuQMFChcKkL3PTeHAj6MU
         R9sMmw4HJeQifB4ok+q9XsCMSi/2ZfPI7bI87hY+CoxtAOz1pH558tNL9bacGlMeNOYo
         uLRhHbGyQEVLWE4KZ6C3IiD5wlU8+S9+BVssPZVIj1wOzymsZsj0wgawCOxiO29p0wtb
         9TZLhP+1LKWlKdeqadsjeu2NrSV4956/Yr0I/m+EKtWe4FH5M3wiSqpJn1Vu6k+WI6he
         gNdQ==
X-Forwarded-Encrypted: i=1; AL+hErG/1l3GPq6Xv5ukqoDTM95eNnGBZ/eZ40enHeR4SIILH/yi1g0jQQnkbiouH+34ZB+bqjUIOcTF8oBSqw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEuDL9KUtZRZFUd66a5GgTb1R4DGleaE0a1L7CulIaAN1r5Pfxj
	paJAb+Xkv/3qGmz62aO3wIO62rjXz8IdgTYs1auFvZCt2ALQOygev05U
X-Gm-Gg: AZFdTZfoq0leUgQc8pMfxVZzEsIUxdZcqlrWjZx/AjlxmX0vCz4pefBRCyWPc6sRzMq
	qFYjfGYXpsSKN9a14LOsxJ7jdpYwXHFjAs2sDOMx13W7wsjCu4oBqTvY+fs5jrWWGGPwIbdoZrF
	49lT+NngPicDdVmchmHsjHzZxbgOqek6dhkN6zlrhEtM+00vzCwSCq6FYsyFBjzuVgi8yPy2CTu
	jJP6AeE6elZCyxkidG6bKH3NP6jaWZiARxPahOZFi8AWk5zseAKFA/ZkHypIVjAX9lkfmbNExr3
	3dfsLUjVvoqmu0UTiucY8XB1EY/UcSyinReea0/3vWOgNrfCkCDXSyeZqDakdz6Bui6oIxJ4nQJ
	gBMvhLiiZfWVMKBDo5+P7ozmUVHKJavv3tfqKWEwlRN3vOt4MNiRtC0KGgzsbw3qJ5U6SvWidBJ
	B4mTyBMVhSOATEQXw4SCsR7CcPgAGWSFB1HisQHygw9Ii0aoVKy9UoHTTVA9YhGDix84F76rrUC
	WBbsRzGZDTYsDTaONzOgH3VBRMlbol/r6Kv9tQjr/STp7DCnnFj6hx9z7PMXCyWmBRJ+uEbJ2KJ
	mx+mcIZ7L3GuNmuTk1dy5PJQYfXYX3KUfu0Zlw0buJ5F7LXORCcNL8/LnsXeEWwUYmxOqJTPCFq
	8inOpIbHU/gmlOc1mdmoqiN2GBwrkdl2NOA==
X-Received: by 2002:a17:907:72d0:b0:c59:9ce4:d701 with SMTP id a640c23a62f3a-c59ea961098mr549250266b.49.1798175354367;
        Thu, 24 Dec 2026 21:09:14 -0800 (PST)
Received: from [10.6.0.3] (17.51-174-230.customer.lyse.net. [51.174.230.17])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f2916sm503600466b.34.2026.12.24.21.09.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 21:09:12 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
Message-ID: <ae7192a5-e717-4b57-8700-9267c8f3790d@gmail.com>
Date: Fri, 25 Dec 2026 06:09:10 +0100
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
Subject: Re: [PATCH v3 2/5] btrfs: dev-replace: drain bios and drop the rbio
 cache at the switch
To: Qu Wenruo <quwenruo.btrfs@gmx.com>
Cc: Qu Wenruo <wqu@suse.com>, David Sterba <dsterba@suse.com>,
 Christoph Berliner <caberliner@gmail.com>, linux-btrfs@vger.kernel.org,
 Chris Mason <mason@kernel.org>
References: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
 <20261224-btrfs-raid56-replace-parity-v3-2-0eb557702f85@gmail.com>
 <19419b07-74cd-4434-b86d-ea1208938c32@gmx.com>
Content-Language: en-US
From: Torstein Eide <torsteine+linux@gmail.com>
In-Reply-To: <19419b07-74cd-4434-b86d-ea1208938c32@gmx.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Den 25.12.2026 00:42, skrev Qu Wenruo:
> 
> 
> 在 2026/12/25 00:03, Torstein Eide 写道:
>> From: Christoph Berliner <caberliner@gmail.com>
>>
>> [PROBLEM]
>> At the end of a RAID56 dev-replace, a write can use old content of the
>> source device. P/Q then do not match the target.
>>
>> This comes from reading the code. It was not seen in a test.
> 
> Then I think you should not use [BUG][CAUSE][FIX] sections.
> 
> Leave that for a complex bug or something you can hit with a simple 
> reproducer.
> 
>>
>> [CAUSE]
>> Content of the source can outlive the switch to the target:
>>
>> - A write that was mapped before the switch can run after a newer write.
> 
> I think this one is real.
> 
>> - Cached rbios have the content of the source, also for sectors that were
>>    not copied.
> 
> But I didn't see this problematic.

> Let's forget RAID56 metadata in the first place, it's highly discouraged 
> in the first place.
> 
> Then it's only NODATASUM can be problematic. For data covered by 
> datasum, the cache should be good.

In my testing, a new file with csums is also lost without the cache clear:
the read fails with EIO, and on my v4 branch if only the 
btrfs_clear_rbio_cache() call is removed. With the call the file is good.

The stale data in the cache is from a deleted file, so there is no csum 
to check it with.

Values are from the script below. Stripe 1 is on the replaced device:

                           disk    rbio cache
     data stripe 0   devA  0xff    0xff    <- both files deleted, so
     data stripe 1   devB  0xff    0xff    <- replace skips this full stripe
     parity          devC  0x00

After the replace, write 0x5d to data stripe 0. The RMW takes data
stripe 1 from the cache:

     data stripe 0   devA  0x5d    0x5d
     data stripe 1   devT  0x00    0xff    <- devT never got 0xff
     parity          devC  0xa2            <- 0x5d ^ 0xff, should be 0x5d

Then devA is missing, rebuilding:

     data stripe 0   devA  0xa2            <- 0xa2 ^ 0x00, csum error

   #!/bin/bash
   # $1-$3: RAID5, $4: replace target, all blank
   wr() { xfs_io -f -c "pwrite -q -S $2 0 $3" -c fsync /mnt/$1; }

   mkfs.btrfs -q -f -d raid5 -m raid1 $1 $2 $3
   mount $1 /mnt
   wr keep 0x11 128k		# fill one full stripe
   wr old0 0xff 64k		# data stripe 0, on $1
   wr old1 0xff 64k		# data stripe 1, on $2
   sync
   rm /mnt/old*
   sync
   btrfs replace start -B $2 $4 /mnt
   wr new 0x5d 64k		# data stripe 0
   umount /mnt
   wipefs -q -a $1
   btrfs device scan --forget
   btrfs device scan > /dev/null
   mount -o degraded,ro $4 /mnt
   od -t x1 /mnt/new

So I would keep it.

Torstein
> 
> Thanks,
> Qu
> 
>>
>> [FIX]
>> Wait for all bios before the switch, and drop the rbio cache after it.
>>
>> Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
>> Signed-off-by: Christoph Berliner <caberliner@gmail.com>
>> [ Torstein: split from one patch, dropped a NULL check, new commit 
>> message ]
>> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
>> ---
>>   fs/btrfs/dev-replace.c | 17 +++++++++++++++--
>>   fs/btrfs/raid56.c      |  3 ++-
>>   fs/btrfs/raid56.h      |  1 +
>>   3 files changed, 18 insertions(+), 3 deletions(-)
>>
>> diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
>> index 0a69d279a02a..500a27b5de87 100644
>> --- a/fs/btrfs/dev-replace.c
>> +++ b/fs/btrfs/dev-replace.c
>> @@ -21,6 +21,7 @@
>>   #include "block-group.h"
>>   #include "fs.h"
>>   #include "accessors.h"
>> +#include "raid56.h"
>>   #include "scrub.h"
>>   /*
>> @@ -914,6 +915,14 @@ static int btrfs_dev_replace_finishing(struct 
>> btrfs_fs_info *fs_info,
>>           }
>>       }
>> +    /*
>> +     * Drain all bios before switching to the target device. Otherwise a
>> +     * RAID56 write mapped before the switch could run after a write 
>> mapped
>> +     * after it, read old data from the source device, and write that 
>> data
>> +     * to the target device.
>> +     */
>> +    btrfs_rm_dev_replace_blocked(fs_info);
>> +
>>       down_write(&dev_replace->rwsem);
>>       dev_replace->replace_state =
>>           scrub_ret ? BTRFS_IOCTL_DEV_REPLACE_STATE_CANCELED
>> @@ -945,7 +954,6 @@ static int btrfs_dev_replace_finishing(struct 
>> btrfs_fs_info *fs_info,
>>           up_write(&dev_replace->rwsem);
>>           mutex_unlock(&fs_info->chunk_mutex);
>>           mutex_unlock(&fs_devices->device_list_mutex);
>> -        btrfs_rm_dev_replace_blocked(fs_info);
>>           if (tgt_device)
>>               btrfs_destroy_dev_replace_tgtdev(tgt_device, true);
>>           /* The source stays a member; re-allow freezing it. */
>> @@ -981,7 +989,12 @@ static int btrfs_dev_replace_finishing(struct 
>> btrfs_fs_info *fs_info,
>>       dev_replace->replace_task = NULL;
>>       up_write(&dev_replace->rwsem);
>> -    btrfs_rm_dev_replace_blocked(fs_info);
>> +
>> +    /*
>> +     * The cached RAID56 stripes have the content of the source 
>> device, also
>> +     * for the sectors which were not copied.
>> +     */
>> +    btrfs_clear_rbio_cache(fs_info);
> 
> Thus I think the rbio cache clearing can be a little overkilled here.
> 
>>       btrfs_rm_dev_replace_remove_srcdev(src_device);
>> diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
>> index 2d8874a5e879..1ecf859b45d0 100644
>> --- a/fs/btrfs/raid56.c
>> +++ b/fs/btrfs/raid56.c
>> @@ -467,7 +467,7 @@ static void remove_rbio_from_cache(struct 
>> btrfs_raid_bio *rbio)
>>   /*
>>    * remove everything in the cache
>>    */
>> -static void btrfs_clear_rbio_cache(struct btrfs_fs_info *info)
>> +void btrfs_clear_rbio_cache(struct btrfs_fs_info *info)
>>   {
>>       struct btrfs_stripe_hash_table *table;
>>       struct btrfs_raid_bio *rbio;
>> @@ -479,6 +479,7 @@ static void btrfs_clear_rbio_cache(struct 
>> btrfs_fs_info *info)
>>           rbio = list_first_entry(&table->stripe_cache,
>>                       struct btrfs_raid_bio, stripe_cache);
>>           __remove_rbio_from_cache(rbio);
>> +        cond_resched_lock(&table->cache_lock);
>>       }
>>       spin_unlock(&table->cache_lock);
>>   }
>> diff --git a/fs/btrfs/raid56.h b/fs/btrfs/raid56.h
>> index c86ffd655360..2509344bd123 100644
>> --- a/fs/btrfs/raid56.h
>> +++ b/fs/btrfs/raid56.h
>> @@ -282,6 +282,7 @@ void raid56_parity_cache_data_folios(struct 
>> btrfs_raid_bio *rbio,
>>                        void *vaddr, u64 data_logical);
>>   int btrfs_alloc_stripe_hash_table(struct btrfs_fs_info *info);
>> +void btrfs_clear_rbio_cache(struct btrfs_fs_info *info);
>>   void btrfs_free_stripe_hash_table(struct btrfs_fs_info *info);
>>   #endif
>>
> 

