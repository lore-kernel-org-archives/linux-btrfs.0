Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796981899;
	b=108TYRL64e1dHgDDNcNH4hxQIAH/FEQg/xpUhTwKLmbKcZRQ4aatCdcG25rRKzioIwqk
	 RsNKNH3kiBmFGSE8XGIe6bKikZt9xnuDm+rQ2qBvWC3PS45Y0FJyk0pP5ThHAFGC4Ro1o
	 /KBawE2i3Qno8VZsK3nt4DHg00I0cKtozwwdMU1jvZ/+N/HyGe0njk8X7gluf+hTxkjAz
	 q+kQb/BnN2bv2YszchNSkpXaJDvd8O/Eq2SoEU0DpRsFv5/l66GaE3/yy5JGL6HreesDO
	 IcuOvlr92iGEITS7PddZfJMWew7y8lZO6FJzDUQGVoLEwAm73J5PdZB2v64Ebt1XD6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981899;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=FX339GH4xvak30icKJFR28QIcDlaPEdwmfRAnjJ3Gbo=;
	b=YWWyTW9cLjxACVjwfOYPcb6nrj3ZtwEkeQTXBtBvI9TPDEX6kwQLWHC0TAFguKGydCc0
	 vs1yAhoT2NnWmIKcyNvfzq8lRE86Se5t6YYcFPE/swRUecd+k0/hEoTOTrKPIIw8aPCh7
	 JPGQadkRwO4CcyHIgrKVtwqnfdKz0hFMGvYllVTxZDDKCA6KZp3abhDUQ6u1QE9XSHf27
	 GU0IPwXi6TXLY89vyPs47JjiCfxMkw0bUnfsembgUu70lzXuUHIeV9JSQHez/eSHONOpI
	 RT+Nna0EqQyajoUq8bhSJOKfJ2X5VTqkk3bIq+9TiVFEEb86zsTIpLt0KCL79l++Lqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dP5DXGJ/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47039606A33F;
	Fri, 11 Dec 2026 09:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dP5DXGJ/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796981899;
	b=nKqXoL8YTDX1yfIoM6KaaFeAk4pEQCF7GjPE1bMx/Lw2iRW+BA58nuxMyTK8n7OQT/Ha
	 Iux7qHPrQs0Qxo5BIB2pLMfYEGoNbudwCR+ZnpnCOKFL7PaY3CDerR4qyxs7jIlaR5KUI
	 5BCDB8rMRP5aiysSEoL7QKFT73nSPBxBXQa7beE+HSrqklA7mfX/qrfBQlC9EVww2nj97
	 i1uAa8yCRv69CKcTB4FEOvV/nTkhYuegRKnCYg4srFog5boCdh1pH9ig8mt9/eyK4pm4B
	 rkXKVFhRjKrvGwJ4RmuBWbtreEDVhEEyaE5BIx1cF2rQlJSwprvm0EwrurPE26eKr9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796981899;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=FX339GH4xvak30icKJFR28QIcDlaPEdwmfRAnjJ3Gbo=;
	b=Njfbz9HcqnziIDJk8F+2eDW5QqU/vd2/60p1WnCn9Cco7XJ0U4ng2B6qsDYRpDye+SKB
	 F3SfhmJF4nAsOFSCwv2I+R3QxXG2waj6D6MjYojyPGTxTbcnbinxJasDe5dmlKZnFDJ8r
	 1n4IN2mIpPARdec0BHGx06/OPoBYj6EnMW8F1rLN9/bqF1vkH0foiUsOxjdTz7Al3FWc3
	 QrG0vVAcQlKubXI7o1O50QSiUjZ8tH0IOn9zGIB45L8tE7FUNMFrSnUt1IdqYrbOofQZw
	 5U2c2Z5U29j6nPXAOLXpZxgC+7MD6g13PLXULD9B1LSL8kz4/0BnFamfAiRGhmtr4hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 80F111F00A06;
	Fri, 11 Dec 2026 09:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981899;
	bh=FX339GH4xvak30icKJFR28QIcDlaPEdwmfRAnjJ3Gbo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dP5DXGJ/0pWpMTqyH/rNXENW/zsG7cxB6Y7bLZ3vvcBpmfyvzT2tAmU2IE8W1kdQ7
	 zZcC1KgMp98ZbpKwgSCePYKQ8Rda9WhEwnWMbdlcdabu1JXR9oodg/vKj2Fxs5nvZC
	 nptyNUt2Jloof1IPtHVf3/lkk4HTC80DBWY3aAiGa8jtHM/LA7jLLl3PfrFEp8H1wC
	 BGD99UgLca2fgF2hqM8W+O03SpkIhSQvZ7dxfbfBwRDbRnhumZz3Uf6Ja7lWP2yo2P
	 LRVwm3f2CHWqywCsWvdhd47JiHj0xuog+6P1s43C6XfDYd6VZYfE9AW7PxTYlGhf5v
	 4OZ6KzF5JyrOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1824952762;
	Fri, 11 Dec 2026 09:38:18 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 09:32:30 +0000
Subject: [PATCH 6.1.y 2/2] ALSA: pcm: oss: Fix setup list UAF on proc write
 error
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-btrfs-alsa-61-v1-2-93d2ccb0b18c@certik.com>
References: <20261211-btrfs-alsa-61-v1-0-93d2ccb0b18c@certik.com>
In-Reply-To: <20261211-btrfs-alsa-61-v1-0-93d2ccb0b18c@certik.com>
To: stable@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>, David Sterba <dsterba@suse.com>, 
 linux-btrfs@vger.kernel.org, cassiogabrielcontato@gmail.com, 
 Takashi Iwai <tiwai@suse.de>, linux-sound@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796981548; l=3652;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=81kePDxW7Gp/NBZlzriDdAp896tu+6tjgEyxsS2VNRI=;
 b=KrMoWC9oQYxB5K9LJwwC5Ap2fs9xXk4c+TFnV+y+bG5PfghctNVO/V6HVySe2xvbjVbyDW25B
 I6D14UGLcMRCNmvBPl1T66n+/ha5RDzznSu7OdKQn3coVPwPel1a5gx
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Cássio Gabriel <cassiogabrielcontato@gmail.com>

commit 4cc54bdd54b337e77115be5b55577d1c58608eae upstream.

snd_pcm_oss_proc_write() links a newly allocated setup entry into the
OSS setup list before duplicating the task name. If the task-name
allocation fails, the error path frees the already linked entry and
leaves setup_list pointing at freed memory.

A later OSS device open can then walk the stale list entry in
snd_pcm_oss_look_for_setup() and dereference freed memory.

Allocate the task name and initialize the setup entry before publishing
the entry on setup_list. Also fetch the initial proc read iterator only
after taking setup_mutex, so all setup_list traversal follows the same
list lifetime rules.

Reported-by: syzbot+8e498074a794999eb41c@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6a1062b7.170a0220.35b2b7.0003.GAE@google.com
Closes: https://syzkaller.appspot.com/bug?extid=8e498074a794999eb41c
Fixes: 060d77b9c04a ("[ALSA] Fix / clean up PCM-OSS setup hooks")
Signed-off-by: Cássio Gabriel <cassiogabrielcontato@gmail.com>
Link: https://patch.msgid.link/20260522-alsa-pcm-oss-setup-uaf-v1-1-40bdcc4d17e8@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
[ adapted to 6.1.y: retain explicit setup_mutex lock and unlock ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.1.y takes setup_mutex with explicit mutex_lock()/mutex_unlock()
instead of guard(), so the new error path and the new continue unlock
it before leaving the iteration.

Tested on v6.1.194: x86_64 W=1 build of pcm_oss.o, base vs patched,
no new warnings; under QEMU/KVM with snd-dummy, the patched kernel
reads the OSS setup list, adds and updates entries, opens the OSS DSP
and clears the list. The kstrdup() failure path was checked in the
source, not exercised.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 sound/core/oss/pcm_oss.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 0d948e99b335..159b111a11f1 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2983,8 +2983,10 @@ static void snd_pcm_oss_proc_read(struct snd_info_entry *entry,
 				  struct snd_info_buffer *buffer)
 {
 	struct snd_pcm_str *pstr = entry->private_data;
-	struct snd_pcm_oss_setup *setup = pstr->oss.setup_list;
+	struct snd_pcm_oss_setup *setup;
+
 	mutex_lock(&pstr->oss.setup_mutex);
+	setup = pstr->oss.setup_list;
 	while (setup) {
 		snd_iprintf(buffer, "%s %u %u%s%s%s%s%s%s\n",
 			    setup->task_name,
@@ -3072,6 +3074,14 @@ static void snd_pcm_oss_proc_write(struct snd_info_entry *entry,
 				mutex_unlock(&pstr->oss.setup_mutex);
 				return;
 			}
+			template.task_name = kstrdup(task_name, GFP_KERNEL);
+			if (!template.task_name) {
+				kfree(setup);
+				buffer->error = -ENOMEM;
+				mutex_unlock(&pstr->oss.setup_mutex);
+				return;
+			}
+			*setup = template;
 			if (pstr->oss.setup_list == NULL)
 				pstr->oss.setup_list = setup;
 			else {
@@ -3079,13 +3089,8 @@ static void snd_pcm_oss_proc_write(struct snd_info_entry *entry,
 				     setup1->next; setup1 = setup1->next);
 				setup1->next = setup;
 			}
-			template.task_name = kstrdup(task_name, GFP_KERNEL);
-			if (! template.task_name) {
-				kfree(setup);
-				buffer->error = -ENOMEM;
-				mutex_unlock(&pstr->oss.setup_mutex);
-				return;
-			}
+			mutex_unlock(&pstr->oss.setup_mutex);
+			continue;
 		}
 		*setup = template;
 		mutex_unlock(&pstr->oss.setup_mutex);

-- 
2.43.0


